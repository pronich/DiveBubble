#include "dive_computer.h"

#include <math.h>
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/time.h>
#include <time.h>

#include <libdivecomputer/context.h>
#include <libdivecomputer/custom.h>
#include <libdivecomputer/descriptor.h>
#include <libdivecomputer/device.h>
#include <libdivecomputer/iterator.h>
#include <libdivecomputer/parser.h>

// libdivecomputer's own Shearwater protocol, used as is: reading the list of dives on its own isn't in its public API.
#include "array.h"
#include "shearwater_common.h"

#define WRITE_TIMEOUT_MS 5000
#define MAX_KNOWN 16

typedef struct packet {
	struct packet *next;
	size_t size, offset;
	uint8_t data[];
} packet;

struct dp_session {
	pthread_mutex_t mutex;
	pthread_cond_t changed;
	packet *first, *last;
	int timeout, lost, cancelled;
	int write_pending, write_ok;
	int limit, count;
	int known_count;
	uint32_t known_serial[MAX_KNOWN], known_dive[MAX_KNOWN];
	int ask, answered, chosen_count;
	uint32_t *chosen;
	dp_event_cb callback;
};

static void emit(dp_session *s, int kind, int64_t a, int64_t b, int64_t c, const void *data, size_t size)
{
	uint8_t *copy = NULL;
	if (size) {
		copy = malloc(size);
		if (!copy) return;
		memcpy(copy, data, size);
	}
	s->callback(kind, a, b, c, copy, (int32_t)size);
}

static struct timespec deadline(int ms)
{
	struct timeval now;
	gettimeofday(&now, NULL);
	struct timespec at = { now.tv_sec + ms / 1000, now.tv_usec * 1000L + (ms % 1000) * 1000000L };
	if (at.tv_nsec >= 1000000000L) { at.tv_sec++; at.tv_nsec -= 1000000000L; }
	return at;
}

// Waits, with the mutex held, until a packet is queued; a negative timeout waits for ever.
static dc_status_t wait_packet(dp_session *s, int timeout)
{
	struct timespec until = deadline(timeout < 0 ? 0 : timeout);
	while (!s->first) {
		if (s->cancelled) return DC_STATUS_CANCELLED;
		if (s->lost) return DC_STATUS_IO;
		if (timeout < 0) pthread_cond_wait(&s->changed, &s->mutex);
		else if (timeout == 0 || pthread_cond_timedwait(&s->changed, &s->mutex, &until) != 0)
			return s->first ? DC_STATUS_SUCCESS : DC_STATUS_TIMEOUT;
	}
	return DC_STATUS_SUCCESS;
}

static void clear_packets(dp_session *s)
{
	while (s->first) {
		packet *next = s->first->next;
		free(s->first);
		s->first = next;
	}
	s->last = NULL;
}

static dc_status_t on_set_timeout(void *user, int timeout)
{
	dp_session *s = user;
	pthread_mutex_lock(&s->mutex);
	s->timeout = timeout;
	pthread_mutex_unlock(&s->mutex);
	return DC_STATUS_SUCCESS;
}

static dc_status_t on_available(void *user, size_t *value)
{
	dp_session *s = user;
	pthread_mutex_lock(&s->mutex);
	*value = s->first ? s->first->size - s->first->offset : 0;
	pthread_mutex_unlock(&s->mutex);
	return DC_STATUS_SUCCESS;
}

static dc_status_t on_poll(void *user, int timeout)
{
	dp_session *s = user;
	pthread_mutex_lock(&s->mutex);
	dc_status_t status = wait_packet(s, timeout);
	pthread_mutex_unlock(&s->mutex);
	return status;
}

// Returns at most one notification, never two joined together.
static dc_status_t on_read(void *user, void *data, size_t size, size_t *actual)
{
	dp_session *s = user;
	size_t n = 0;
	pthread_mutex_lock(&s->mutex);
	dc_status_t status = wait_packet(s, s->timeout);
	if (status == DC_STATUS_SUCCESS) {
		packet *p = s->first;
		n = p->size - p->offset;
		if (n > size) n = size;
		memcpy(data, p->data + p->offset, n);
		p->offset += n;
		if (p->offset == p->size) {
			s->first = p->next;
			if (!s->first) s->last = NULL;
			free(p);
		}
	}
	pthread_mutex_unlock(&s->mutex);
	if (actual) *actual = n;
	return status;
}

static dc_status_t on_write(void *user, const void *data, size_t size, size_t *actual)
{
	dp_session *s = user;
	dc_status_t status = DC_STATUS_SUCCESS;
	if (actual) *actual = 0;
	pthread_mutex_lock(&s->mutex);
	if (s->lost) status = DC_STATUS_IO;
	else s->write_pending = 1;
	pthread_mutex_unlock(&s->mutex);
	if (status != DC_STATUS_SUCCESS) return status;

	emit(s, DP_WRITE, 0, 0, 0, data, size);

	struct timespec until = deadline(WRITE_TIMEOUT_MS);
	pthread_mutex_lock(&s->mutex);
	while (s->write_pending && !s->lost)
		if (pthread_cond_timedwait(&s->changed, &s->mutex, &until) != 0) break;
	if (s->write_pending) status = s->lost ? DC_STATUS_IO : DC_STATUS_TIMEOUT;
	else if (!s->write_ok) status = DC_STATUS_IO;
	s->write_pending = 0;
	pthread_mutex_unlock(&s->mutex);
	if (status == DC_STATUS_SUCCESS && actual) *actual = size;
	return status;
}

static dc_status_t on_purge(void *user, dc_direction_t direction)
{
	dp_session *s = user;
	if (direction & DC_DIRECTION_INPUT) {
		pthread_mutex_lock(&s->mutex);
		clear_packets(s);
		pthread_mutex_unlock(&s->mutex);
	}
	return DC_STATUS_SUCCESS;
}

static dc_status_t on_sleep(void *user, unsigned int ms)
{
	(void)user;
	struct timespec time = { ms / 1000, (ms % 1000) * 1000000L };
	nanosleep(&time, NULL);
	return DC_STATUS_SUCCESS;
}

static const dc_custom_cbs_t callbacks = {
	.set_timeout = on_set_timeout,
	.get_available = on_available,
	.poll = on_poll,
	.read = on_read,
	.write = on_write,
	.purge = on_purge,
	.sleep = on_sleep,
};

static void on_log(dc_context_t *context, dc_loglevel_t level, const char *file, unsigned int line, const char *function, const char *message, void *user)
{
	(void)context; (void)file;
	char text[512];
	int n = snprintf(text, sizeof(text), "%s:%u %s", function, line, message);
	if (n > 0) emit(user, DP_LOG, level, 0, 0, text, (size_t)n < sizeof(text) ? (size_t)n : sizeof(text) - 1);
}

static void on_event(dc_device_t *device, dc_event_type_t event, const void *data, void *user)
{
	if (event == DC_EVENT_PROGRESS) {
		const dc_event_progress_t *p = data;
		emit(user, DP_PROGRESS, p->current, p->maximum, 0, NULL, 0);
	} else if (event == DC_EVENT_DEVINFO) {
		const dc_event_devinfo_t *d = data;
		dp_session *s = user;
		// The serial is only known now, and the list of dives is read after this event.
		for (int i = 0; i < s->known_count; i++) {
			uint32_t mark = s->known_dive[i];
			const unsigned char bytes[4] = { mark >> 24, mark >> 16, mark >> 8, mark };
			if (s->known_serial[i] == d->serial) dc_device_set_fingerprint(device, bytes, sizeof(bytes));
		}
		emit(user, DP_DEVICE, d->model, d->firmware, d->serial, NULL, 0);
	}
}

static int is_cancelled(void *user)
{
	dp_session *s = user;
	pthread_mutex_lock(&s->mutex);
	int cancelled = s->cancelled;
	pthread_mutex_unlock(&s->mutex);
	return cancelled;
}

static int on_dive(const unsigned char *data, unsigned int size, const unsigned char *fingerprint, unsigned int fsize, void *user)
{
	dp_session *s = user;
	int64_t mark = 0;
	for (unsigned int i = 0; i < fsize && i < 8; i++) mark = mark << 8 | fingerprint[i];
	emit(s, DP_DIVE, mark, 0, 0, data, size);
	return ++s->count < s->limit;
}

static dc_descriptor_t *find_model(dc_context_t *context, uint32_t model)
{
	dc_iterator_t *iterator = NULL;
	dc_descriptor_t *found = NULL, *item = NULL;
	if (dc_descriptor_iterator_new(&iterator, context) != DC_STATUS_SUCCESS) return NULL;
	while (!found && dc_iterator_next(iterator, &item) == DC_STATUS_SUCCESS) {
		if (dc_descriptor_get_type(item) == DC_FAMILY_SHEARWATER_PETREL && dc_descriptor_get_model(item) == model) found = item;
		else dc_descriptor_free(item);
	}
	dc_iterator_free(iterator);
	return found;
}

dp_session *dp_new(dp_event_cb callback)
{
	dp_session *s = calloc(1, sizeof(*s));
	if (!s) return NULL;
	pthread_mutex_init(&s->mutex, NULL);
	pthread_cond_init(&s->changed, NULL);
	s->timeout = -1;
	s->callback = callback;
	return s;
}

void dp_delete(dp_session *s)
{
	if (!s) return;
	clear_packets(s);
	free(s->chosen);
	pthread_cond_destroy(&s->changed);
	pthread_mutex_destroy(&s->mutex);
	free(s);
}

void dp_push(dp_session *s, const uint8_t *data, int32_t size)
{
	if (size <= 0) return;
	packet *p = malloc(sizeof(*p) + (size_t)size);
	if (!p) return;
	p->next = NULL;
	p->size = (size_t)size;
	p->offset = 0;
	memcpy(p->data, data, (size_t)size);
	pthread_mutex_lock(&s->mutex);
	if (s->last) s->last->next = p; else s->first = p;
	s->last = p;
	pthread_cond_broadcast(&s->changed);
	pthread_mutex_unlock(&s->mutex);
}

void dp_write_done(dp_session *s, int32_t ok)
{
	pthread_mutex_lock(&s->mutex);
	s->write_pending = 0;
	s->write_ok = ok;
	pthread_cond_broadcast(&s->changed);
	pthread_mutex_unlock(&s->mutex);
}

static void raise_flag(dp_session *s, int *flag)
{
	pthread_mutex_lock(&s->mutex);
	*flag = 1;
	pthread_cond_broadcast(&s->changed);
	pthread_mutex_unlock(&s->mutex);
}

void dp_known(dp_session *s, uint32_t serial, uint32_t dive)
{
	if (s->known_count == MAX_KNOWN) return;
	s->known_serial[s->known_count] = serial;
	s->known_dive[s->known_count++] = dive;
}

void dp_ask(dp_session *s) { s->ask = 1; }

void dp_choose(dp_session *s, const uint32_t *dives, int32_t count)
{
	uint32_t *copy = count > 0 ? malloc(sizeof(*copy) * (size_t)count) : NULL;
	if (copy) memcpy(copy, dives, sizeof(*copy) * (size_t)count);
	pthread_mutex_lock(&s->mutex);
	free(s->chosen);
	s->chosen = copy;
	s->chosen_count = copy ? count : 0;
	s->answered = 1;
	pthread_cond_broadcast(&s->changed);
	pthread_mutex_unlock(&s->mutex);
}

static int wait_choice(dp_session *s)
{
	pthread_mutex_lock(&s->mutex);
	while (!s->answered && !s->cancelled && !s->lost) pthread_cond_wait(&s->changed, &s->mutex);
	int ok = s->answered && !s->cancelled && !s->lost;
	pthread_mutex_unlock(&s->mutex);
	return ok;
}

static int is_chosen(dp_session *s, uint32_t dive)
{
	if (!s->ask) return 1;
	for (int i = 0; i < s->chosen_count; i++) {
		if (s->chosen[i] == dive) return 1;
	}
	return 0;
}

// libdivecomputer's shearwater_petrel_device_foreach, with a pause to pick dives after the list.
#define MANIFEST_ADDR 0xE0000000
#define MANIFEST_SIZE 0x600
#define DIVE_SIZE 0xFFFFFF
#define RECORD_SIZE 0x20
#define RECORD_COUNT (MANIFEST_SIZE / RECORD_SIZE)

static dc_status_t read_dives(dp_session *s, dc_device_t *abstract)
{
	shearwater_common_device_t *device = (shearwater_common_device_t *) abstract;
	unsigned char serial_text[8] = {0}, serial[4] = {0}, firmware_text[12] = {0}, model = 0, logupload[9] = {0};
	unsigned int firmware_size = 0;
	dc_status_t rc = shearwater_common_rdbi(device, ID_SERIAL, serial_text, sizeof(serial_text), NULL);
	if (rc == DC_STATUS_SUCCESS && array_convert_hex2bin(serial_text, sizeof(serial_text), serial, sizeof(serial)) != 0) rc = DC_STATUS_DATAFORMAT;
	if (rc == DC_STATUS_SUCCESS) rc = shearwater_common_rdbi(device, ID_FIRMWARE, firmware_text, sizeof(firmware_text), &firmware_size);
	if (rc == DC_STATUS_SUCCESS) rc = shearwater_common_rdbi(device, ID_MODEL, &model, sizeof(model), NULL);
	if (rc == DC_STATUS_SUCCESS) rc = shearwater_common_rdbi(device, ID_LOGUPLOAD, logupload, sizeof(logupload), NULL);
	if (rc != DC_STATUS_SUCCESS) return rc;

	unsigned int firmware = 0;
	for (unsigned int i = 1; i < firmware_size && firmware_text[i] >= '0' && firmware_text[i] <= '9'; i++) firmware = firmware * 10 + firmware_text[i] - '0';
	uint32_t serial_number = array_uint32_be(serial);
	emit(s, DP_DEVICE, model, firmware, serial_number, NULL, 0);

	unsigned int base = array_uint32_be(logupload + 1);
	if (base == 0xDD000000 || base == 0xC0000000 || base == 0x90000000) base = 0xC0000000;
	else if (base != 0x80000000) return DC_STATUS_DATAFORMAT;

	// Without a list to pick from, reading stops at the newest dive loaded before.
	uint32_t stop_at = 0;
	for (int i = 0; i < s->known_count && !s->ask; i++) {
		if (s->known_serial[i] == serial_number) stop_at = s->known_dive[i];
	}

	dc_buffer_t *page = dc_buffer_new(MANIFEST_SIZE), *records = dc_buffer_new(MANIFEST_SIZE);
	if (!page || !records) rc = DC_STATUS_NOMEMORY;
	while (rc == DC_STATUS_SUCCESS) {
		rc = shearwater_common_download(device, page, MANIFEST_ADDR, MANIFEST_SIZE, 0, NULL);
		if (rc != DC_STATUS_SUCCESS) break;
		const unsigned char *data = dc_buffer_get_data(page);
		unsigned int size = dc_buffer_get_size(page), count = 0, end = 0;
		for (unsigned int offset = 0; offset + RECORD_SIZE <= size && !end; offset += RECORD_SIZE) {
			unsigned int header = array_uint16_be(data + offset);
			if (header == 0x5A23) count++; // deleted on the computer
			else if (header != 0xA5C4 || (stop_at && array_uint32_be(data + offset + 4) == stop_at)) end = 1;
			else if (dc_buffer_append(records, data + offset, RECORD_SIZE)) count++;
			else rc = DC_STATUS_NOMEMORY, end = 1;
		}
		if (end || count != RECORD_COUNT) break;
	}

	const unsigned char *list = records ? dc_buffer_get_data(records) : NULL;
	unsigned int total = records ? dc_buffer_get_size(records) / RECORD_SIZE : 0;
	if (rc == DC_STATUS_SUCCESS && s->ask) {
		// The record holds the start and, after it, the end of the dive, both as the computer's clock showed them.
		for (unsigned int i = 0; i < total; i++) {
			emit(s, DP_LISTED, array_uint32_be(list + i * RECORD_SIZE + 4), array_uint32_be(list + i * RECORD_SIZE + 8), i, NULL, 0);
		}
		emit(s, DP_CHOOSE, total, 0, 0, NULL, 0);
		if (!wait_choice(s)) rc = is_cancelled(s) ? DC_STATUS_CANCELLED : DC_STATUS_IO;
	}

	unsigned int wanted = 0, done = 0;
	for (unsigned int i = 0; i < total; i++) wanted += is_chosen(s, array_uint32_be(list + i * RECORD_SIZE + 4));
	dc_event_progress_t progress = EVENT_PROGRESS_INITIALIZER;
	for (unsigned int i = 0; i < total && rc == DC_STATUS_SUCCESS && s->count < s->limit; i++) {
		const unsigned char *record = list + i * RECORD_SIZE;
		if (!is_chosen(s, array_uint32_be(record + 4))) continue;
		progress.current = NSTEPS * done;
		progress.maximum = NSTEPS * wanted;
		rc = shearwater_common_download(device, page, base + array_uint32_be(record + 20), DIVE_SIZE, 1, &progress);
		if (rc != DC_STATUS_SUCCESS) break;
		done++;
		const unsigned char *dive = dc_buffer_get_data(page);
		on_dive(dive, dc_buffer_get_size(page), dive + 12, 4, s);
	}
	dc_buffer_free(page);
	dc_buffer_free(records);
	return rc;
}

void dp_lost(dp_session *s) { raise_flag(s, &s->lost); }
void dp_cancel(dp_session *s) { raise_flag(s, &s->cancelled); }

int32_t dp_download(dp_session *s, uint32_t model, int32_t limit)
{
	dc_context_t *context = NULL;
	dc_descriptor_t *descriptor = NULL;
	dc_iostream_t *stream = NULL;
	dc_device_t *device = NULL;
	s->limit = limit;
	s->count = 0;

	dc_status_t status = dc_context_new(&context);
	if (status == DC_STATUS_SUCCESS) {
		dc_context_set_loglevel(context, DC_LOGLEVEL_WARNING);
		dc_context_set_logfunc(context, on_log, s);
		descriptor = find_model(context, model);
		status = descriptor ? DC_STATUS_SUCCESS : DC_STATUS_UNSUPPORTED;
	}
	if (status == DC_STATUS_SUCCESS) status = dc_custom_open(&stream, context, DC_TRANSPORT_BLE, &callbacks, s);
	if (status == DC_STATUS_SUCCESS) status = dc_device_open(&device, context, descriptor, stream);
	if (status == DC_STATUS_SUCCESS) {
		dc_device_set_cancel(device, is_cancelled, s);
		dc_device_set_events(device, DC_EVENT_PROGRESS | DC_EVENT_DEVINFO, on_event, s);
		status = read_dives(s, device);
	}
	if (device) dc_device_close(device);
	if (stream) dc_iostream_close(stream);
	if (descriptor) dc_descriptor_free(descriptor);
	if (context) dc_context_free(context);
	emit(s, DP_DONE, status, s->count, 0, NULL, 0);
	return status;
}

typedef struct {
	dp_dive *dive;
	int capacity, failed, gas;
} sample_state;

static void on_sample(dc_sample_type_t type, const dc_sample_value_t *value, void *user)
{
	sample_state *state = user;
	dp_dive *dive = state->dive;
	if (state->failed) return;
	if (type == DC_SAMPLE_TIME) {
		if (dive->sample_count == state->capacity) {
			int capacity = state->capacity ? state->capacity * 2 : 512;
			dp_sample *grown = realloc(dive->samples, (size_t)capacity * sizeof(*grown));
			if (!grown) { state->failed = 1; return; }
			dive->samples = grown;
			state->capacity = capacity;
		}
		dp_sample *sample = &dive->samples[dive->sample_count++];
		*sample = (dp_sample){ value->time / 1000.0, NAN, NAN, NAN, -1, -1, -1, state->gas, -1, -1 };
		return;
	}
	if (!dive->sample_count) return;
	dp_sample *sample = &dive->samples[dive->sample_count - 1];
	switch (type) {
	case DC_SAMPLE_DEPTH: sample->depth = value->depth; break;
	case DC_SAMPLE_TEMPERATURE: sample->temperature = value->temperature; break;
	case DC_SAMPLE_GASMIX: sample->gas = state->gas = (int)value->gasmix; break;
	case DC_SAMPLE_CNS: sample->cns = (int32_t)lround(value->cns * 100); break;
	case DC_SAMPLE_DECO:
		sample->deco_type = (int32_t)value->deco.type;
		sample->deco_depth = value->deco.depth;
		sample->deco_time = (int32_t)value->deco.time;
		sample->tts = (int32_t)value->deco.tts;
		break;
	default: break;
	}
}

// GF99 sits in Shearwater's own sample records (PNF, 32 bytes, type 0x01, byte 25), one per DC_SAMPLE_TIME.
static void read_gf99(dp_dive *dive, const uint8_t *data, int32_t size)
{
	if (size < 32 || (data[0] == 0xFF && data[1] == 0xFF)) return;
	int32_t records = 0;
	for (int32_t off = 0; off + 32 <= size; off += 32) {
		// Freedive and Avelo records don't map one to one onto samples.
		if (data[off] == 0x02 || data[off] == 0x03) return;
		if (data[off] == 0x01) records++;
	}
	if (records != dive->sample_count) return;
	int32_t i = 0;
	for (int32_t off = 0; off + 32 <= size; off += 32) {
		if (data[off] != 0x01) continue;
		uint8_t gf = data[off + 25];
		// 255 while tissues are still loading.
		dive->samples[i++].gf99 = gf == 0xFF ? -1 : gf;
	}
}

dp_dive *dp_parse(uint32_t model, const uint8_t *data, int32_t size)
{
	dp_dive *dive = calloc(1, sizeof(*dive));
	if (!dive) return NULL;
	dive->gf_low = dive->gf_high = dive->dive_time = -1;
	dive->max_depth = NAN;

	dc_context_t *context = NULL;
	dc_descriptor_t *descriptor = NULL;
	dc_parser_t *parser = NULL;
	dc_status_t status = dc_context_new(&context);
	if (status == DC_STATUS_SUCCESS) {
		dc_context_set_loglevel(context, DC_LOGLEVEL_NONE);
		descriptor = find_model(context, model);
		status = descriptor ? dc_parser_new2(&parser, context, descriptor, data, (size_t)size) : DC_STATUS_UNSUPPORTED;
	}
	if (status == DC_STATUS_SUCCESS) {
		dc_datetime_t at = { 0 };
		status = dc_parser_get_datetime(parser, &at);
		dive->year = at.year; dive->month = at.month; dive->day = at.day;
		dive->hour = at.hour; dive->minute = at.minute; dive->second = at.second;
	}
	if (status == DC_STATUS_SUCCESS) {
		unsigned int seconds = 0, gases = 0;
		double depth = 0;
		dc_decomodel_t deco = { 0 };
		if (dc_parser_get_field(parser, DC_FIELD_DIVETIME, 0, &seconds) == DC_STATUS_SUCCESS) dive->dive_time = (int32_t)seconds;
		if (dc_parser_get_field(parser, DC_FIELD_MAXDEPTH, 0, &depth) == DC_STATUS_SUCCESS) dive->max_depth = depth;
		if (dc_parser_get_field(parser, DC_FIELD_DECOMODEL, 0, &deco) == DC_STATUS_SUCCESS && deco.type == DC_DECOMODEL_BUHLMANN) {
			dive->gf_low = (int32_t)deco.params.gf.low;
			dive->gf_high = (int32_t)deco.params.gf.high;
		}
		if (dc_parser_get_field(parser, DC_FIELD_GASMIX_COUNT, 0, &gases) != DC_STATUS_SUCCESS) gases = 0;
		for (unsigned int i = 0; i < gases && i < 20; i++) {
			dc_gasmix_t mix = { 0 };
			if (dc_parser_get_field(parser, DC_FIELD_GASMIX, i, &mix) != DC_STATUS_SUCCESS) break;
			dive->oxygen[i] = mix.oxygen;
			dive->helium[i] = mix.helium;
			dive->gas_count++;
		}
		sample_state state = { .dive = dive, .gas = -1 };
		status = dc_parser_samples_foreach(parser, on_sample, &state);
		if (state.failed) status = DC_STATUS_NOMEMORY;
		if (status == DC_STATUS_SUCCESS && dc_descriptor_get_type(descriptor) == DC_FAMILY_SHEARWATER_PETREL) read_gf99(dive, data, size);
	}
	if (parser) dc_parser_destroy(parser);
	if (descriptor) dc_descriptor_free(descriptor);
	if (context) dc_context_free(context);
	dive->status = status;
	return dive;
}

void dp_dive_free(dp_dive *dive)
{
	if (!dive) return;
	free(dive->samples);
	free(dive);
}

void dp_free(void *data) { free(data); }
uint8_t *dp_alloc(int32_t size) { return malloc((size_t)size); }
