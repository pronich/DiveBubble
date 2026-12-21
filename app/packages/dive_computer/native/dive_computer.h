// Thin bridge between libdivecomputer and an app that owns the Bluetooth link.
#ifndef DIVE_COMPUTER_H
#define DIVE_COMPUTER_H

#include <stdint.h>

#if defined(_WIN32)
#define DP_EXPORT __declspec(dllexport)
#else
#define DP_EXPORT __attribute__((visibility("default")))
#endif

enum { DP_WRITE = 1, DP_DIVE = 2, DP_PROGRESS = 3, DP_DEVICE = 4, DP_LOG = 5, DP_DONE = 6, DP_LISTED = 7, DP_CHOOSE = 8 };

// One asynchronous event. `data` is malloc'ed for the receiver, who returns it with dp_free.
typedef void (*dp_event_cb)(int32_t kind, int64_t a, int64_t b, int64_t c, uint8_t *data, int32_t size);

typedef struct dp_session dp_session;

typedef struct {
	double time, depth, temperature;
	double deco_depth;
	int32_t deco_type, deco_time, tts, gas;
	// -1 when the computer gave none: CNS in %, GF99 in % (Shearwater writes it, libdivecomputer skips it).
	int32_t cns, gf99;
} dp_sample;

typedef struct {
	int32_t status;
	int32_t year, month, day, hour, minute, second;
	int32_t dive_time, gf_low, gf_high;
	double max_depth;
	int32_t gas_count, sample_count;
	double oxygen[20], helium[20];
	dp_sample *samples;
} dp_dive;

DP_EXPORT dp_session *dp_new(dp_event_cb callback);
DP_EXPORT void dp_delete(dp_session *session);
// One call per Bluetooth notification: packet borders matter, Shearwater puts a header in each.
DP_EXPORT void dp_push(dp_session *session, const uint8_t *data, int32_t size);
DP_EXPORT void dp_write_done(dp_session *session, int32_t ok);
// Call before dp_download: on the computer with this serial, stop at this already loaded dive.
DP_EXPORT void dp_known(dp_session *session, uint32_t serial, uint32_t dive);
// Call before dp_download: list every dive (DP_LISTED, then DP_CHOOSE) and wait for dp_choose.
DP_EXPORT void dp_ask(dp_session *session);
// The dives to read, by the id DP_LISTED gave; the connection stays open while the diver picks.
DP_EXPORT void dp_choose(dp_session *session, const uint32_t *dives, int32_t count);
DP_EXPORT void dp_lost(dp_session *session);
DP_EXPORT void dp_cancel(dp_session *session);
// Blocks until finished: call it off the main thread. DP_DONE is always the last event.
DP_EXPORT int32_t dp_download(dp_session *session, uint32_t model, int32_t limit);
DP_EXPORT dp_dive *dp_parse(uint32_t model, const uint8_t *data, int32_t size);
DP_EXPORT void dp_dive_free(dp_dive *dive);
DP_EXPORT void dp_free(void *data);
DP_EXPORT uint8_t *dp_alloc(int32_t size);

#endif
