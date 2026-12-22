package divelog

import (
	"context"
	"database/sql"
	"encoding/json"
	"errors"
	"time"

	"github.com/google/uuid"
	"github.com/jackc/pgx/v5/pgconn"
)

var ErrNotFound = errors.New("dive log entry not found")
var ErrTimeTaken = errors.New("another dive already starts at this time")

func uniqueViolation(err error) bool {
	var pgErr *pgconn.PgError
	return errors.As(err, &pgErr) && pgErr.Code == "23505"
}

type Repository struct {
	DB *sql.DB
}

func NewRepository(db *sql.DB) *Repository {
	return &Repository{DB: db}
}

const entryColumns = `id, user_id, trip_id, source, dived_at, max_depth_m, avg_depth_m, duration_minutes,
	min_temperature_c, country, site_name, latitude, longitude, notes, profile_samples, created_at, gases, utc_offset_minutes, photo_url, buddies, computer_dive_id, group_id, shared_by_user_id, chart_version`

func scanEntry(row interface{ Scan(...any) error }, e *Entry) error {
	var samplesJSON, gasesJSON, buddiesJSON []byte
	if err := row.Scan(
		&e.ID, &e.UserID, &e.TripID, &e.Source, &e.DivedAt, &e.MaxDepthM, &e.AvgDepthM, &e.DurationMinutes,
		&e.MinTemperatureC, &e.Country, &e.SiteName, &e.Latitude, &e.Longitude, &e.Notes, &samplesJSON, &e.CreatedAt,
		&gasesJSON, &e.UTCOffsetMinutes, &e.PhotoURL, &buddiesJSON, &e.ComputerDiveID, &e.GroupID, &e.SharedByUserID, &e.ChartVersion,
	); err != nil {
		return err
	}
	if len(samplesJSON) > 0 {
		if err := json.Unmarshal(samplesJSON, &e.ProfileSamples); err != nil {
			return err
		}
	}
	if len(gasesJSON) > 0 {
		if err := json.Unmarshal(gasesJSON, &e.Gases); err != nil {
			return err
		}
	}
	if len(buddiesJSON) > 0 {
		return json.Unmarshal(buddiesJSON, &e.Buddies)
	}
	return nil
}

// nullableJSON stores an empty list as NULL, the column's "not known" value.
func nullableJSON[T any](items []T) ([]byte, error) {
	if len(items) == 0 {
		return nil, nil
	}
	return json.Marshal(items)
}

// Create inserts one entry; onConflictSkip=false lets a manual duplicate timestamp surface as a genuine error, while true (imports) silently skips a dive already logged at that dived_at rather than erroring the whole batch.
func (r *Repository) Create(ctx context.Context, e Entry, onConflictSkip bool) (Entry, bool, error) {
	samplesJSON, err := nullableJSON(e.ProfileSamples)
	if err != nil {
		return Entry{}, false, err
	}
	gasesJSON, err := nullableJSON(e.Gases)
	if err != nil {
		return Entry{}, false, err
	}
	buddiesJSON, err := nullableJSON(e.Buddies)
	if err != nil {
		return Entry{}, false, err
	}
	if e.ID == uuid.Nil {
		e.ID = uuid.New()
	}

	conflictClause := ""
	if onConflictSkip {
		conflictClause = "ON CONFLICT (user_id, dived_at) DO NOTHING"
	}

	var out Entry
	row := r.DB.QueryRowContext(ctx, `
		INSERT INTO dive_log_entries (id, user_id, trip_id, source, dived_at, max_depth_m, avg_depth_m, duration_minutes,
			min_temperature_c, country, site_name, latitude, longitude, notes, profile_samples,
			gases, utc_offset_minutes, buddies, computer_dive_id, group_id, shared_by_user_id, chart_version)
		VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $20, $21, $22)
		`+conflictClause+`
		RETURNING `+entryColumns+`
	`, e.ID, e.UserID, e.TripID, e.Source, e.DivedAt, e.MaxDepthM, e.AvgDepthM, e.DurationMinutes,
		e.MinTemperatureC, e.Country, e.SiteName, e.Latitude, e.Longitude, e.Notes, samplesJSON,
		gasesJSON, e.UTCOffsetMinutes, buddiesJSON, e.ComputerDiveID, e.GroupID, e.SharedByUserID, e.ChartVersion)

	if err := scanEntry(row, &out); err != nil {
		if errors.Is(err, sql.ErrNoRows) {
			// Only reachable when onConflictSkip suppressed the insert; a real duplicate on a non-deduped manual add instead surfaces as a unique-constraint error.
			return Entry{}, false, nil
		}
		if uniqueViolation(err) {
			return Entry{}, false, ErrTimeTaken
		}
		return Entry{}, false, err
	}
	return out, true, nil
}

// NearbyDives compares wall clocks; a dive saved without a zone is read in the file's own offset, as an instant.
func (r *Repository) NearbyDives(ctx context.Context, userID uuid.UUID, wallClock time.Time, offsetMinutes int, window time.Duration) ([]DiveShape, error) {
	rows, err := r.DB.QueryContext(ctx, `
		SELECT id, dived_at + make_interval(mins => COALESCE(utc_offset_minutes, $4)), max_depth_m, duration_minutes,
			jsonb_array_length(COALESCE(profile_samples, '[]'::jsonb)) > 0, utc_offset_minutes
		FROM dive_log_entries
		WHERE user_id = $1
		  AND dived_at + make_interval(mins => COALESCE(utc_offset_minutes, $4)) BETWEEN $2 AND $3
	`, userID, wallClock.Add(-window), wallClock.Add(window), offsetMinutes)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	var out []DiveShape
	for rows.Next() {
		var d DiveShape
		if err := rows.Scan(&d.ID, &d.Start, &d.MaxDepthM, &d.DurationMinutes, &d.HasChart, &d.UTCOffsetMinutes); err != nil {
			return nil, err
		}
		out = append(out, d)
	}
	return out, rows.Err()
}

// Update replaces every editable field and the group but never source, avg_depth_m, or profile_samples: those only come from an importer or SetComputerData.
func (r *Repository) Update(ctx context.Context, id uuid.UUID, e Entry) (Entry, error) {
	gasesJSON, err := nullableJSON(e.Gases)
	if err != nil {
		return Entry{}, err
	}
	buddiesJSON, err := nullableJSON(e.Buddies)
	if err != nil {
		return Entry{}, err
	}
	var out Entry
	if err := scanEntry(r.DB.QueryRowContext(ctx, `
		UPDATE dive_log_entries
		SET dived_at = $2, max_depth_m = $3, duration_minutes = $4, min_temperature_c = $5,
			country = $6, site_name = $7, notes = $8, gases = $9, buddies = $10, group_id = $11
		WHERE id = $1
		RETURNING `+entryColumns+`
	`, id, e.DivedAt, e.MaxDepthM, e.DurationMinutes, e.MinTemperatureC, e.Country, e.SiteName, e.Notes, gasesJSON, buddiesJSON, e.GroupID), &out); err != nil {
		if uniqueViolation(err) {
			return Entry{}, ErrTimeTaken
		}
		if errors.Is(err, sql.ErrNoRows) {
			return Entry{}, ErrNotFound
		}
		return Entry{}, err
	}
	return out, nil
}

// AddChart puts a file's chart and measurements on a chartless dive, keeping the diver's own site, notes and buddies.
// ReplaceSamples swaps the stored chart for a fuller read of the same one.
func (r *Repository) ReplaceSamples(ctx context.Context, id uuid.UUID, samples []ProfileSample) error {
	samplesJSON, err := nullableJSON(samples)
	if err != nil {
		return err
	}
	_, err = r.DB.ExecContext(ctx, `UPDATE dive_log_entries SET profile_samples = $2, chart_version = $3 WHERE id = $1`, id, samplesJSON, CurrentChartVersion)
	return err
}

func (r *Repository) AddChart(ctx context.Context, id uuid.UUID, e Entry) (bool, error) {
	samplesJSON, err := nullableJSON(e.ProfileSamples)
	if err != nil {
		return false, err
	}
	var gasesJSON []byte
	if len(e.Gases) > 0 {
		if gasesJSON, err = nullableJSON(e.Gases); err != nil {
			return false, err
		}
	}
	res, err := r.DB.ExecContext(ctx, `
		UPDATE dive_log_entries SET
			source = $2, dived_at = $3, utc_offset_minutes = $4, profile_samples = $5,
			max_depth_m = COALESCE($6, max_depth_m), avg_depth_m = COALESCE($7, avg_depth_m),
			duration_minutes = COALESCE($8, duration_minutes), min_temperature_c = COALESCE($9, min_temperature_c),
			gases = COALESCE($10, gases), computer_dive_id = COALESCE(computer_dive_id, $11),
			site_name = COALESCE(NULLIF(trim(site_name), ''), $12), country = COALESCE(NULLIF(trim(country), ''), $13),
			latitude = COALESCE(latitude, $14), longitude = COALESCE(longitude, $15), chart_version = $16
		WHERE id = $1 AND jsonb_array_length(COALESCE(profile_samples, '[]'::jsonb)) = 0
	`, id, SourceImported, e.DivedAt, e.UTCOffsetMinutes, samplesJSON, e.MaxDepthM, e.AvgDepthM, e.DurationMinutes,
		e.MinTemperatureC, gasesJSON, e.ComputerDiveID, e.SiteName, e.Country, e.Latitude, e.Longitude, e.ChartVersion)
	if uniqueViolation(err) {
		return false, nil
	}
	if err != nil {
		return false, err
	}
	n, err := res.RowsAffected()
	return n == 1, err
}

// SetComputerData adds what a dive computer recorded to a dive that is already in the log.
func (r *Repository) SetComputerData(ctx context.Context, id uuid.UUID, data ComputerData) (Entry, error) {
	samplesJSON, err := nullableJSON(data.ProfileSamples)
	if err != nil {
		return Entry{}, err
	}
	var out Entry
	err = scanEntry(r.DB.QueryRowContext(ctx, `
		UPDATE dive_log_entries SET source = $2, computer_dive_id = $3, avg_depth_m = $4, profile_samples = $5, chart_version = $6
		WHERE id = $1 RETURNING `+entryColumns,
		id, SourceImported, data.DiveID, data.AvgDepthM, samplesJSON, data.ChartVersion), &out)
	if errors.Is(err, sql.ErrNoRows) {
		return Entry{}, ErrNotFound
	}
	return out, err
}

// SetPhoto stores the dive's single photo; nil removes it.
func (r *Repository) SetPhoto(ctx context.Context, id uuid.UUID, url *string) (Entry, error) {
	var out Entry
	err := scanEntry(r.DB.QueryRowContext(ctx, `
		UPDATE dive_log_entries SET photo_url = $2 WHERE id = $1 RETURNING `+entryColumns,
		id, url), &out)
	if errors.Is(err, sql.ErrNoRows) {
		return Entry{}, ErrNotFound
	}
	return out, err
}

func (r *Repository) ListByUser(ctx context.Context, userID uuid.UUID) ([]Entry, error) {
	rows, err := r.DB.QueryContext(ctx, `
		SELECT `+entryColumns+` FROM dive_log_entries WHERE user_id = $1 ORDER BY dived_at DESC
	`, userID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	entries := []Entry{}
	for rows.Next() {
		var e Entry
		if err := scanEntry(rows, &e); err != nil {
			return nil, err
		}
		entries = append(entries, e)
	}
	return entries, rows.Err()
}

func (r *Repository) GetByID(ctx context.Context, id uuid.UUID) (Entry, error) {
	var e Entry
	if err := scanEntry(r.DB.QueryRowContext(ctx, `
		SELECT `+entryColumns+` FROM dive_log_entries WHERE id = $1
	`, id), &e); err != nil {
		if errors.Is(err, sql.ErrNoRows) {
			return Entry{}, ErrNotFound
		}
		return Entry{}, err
	}
	return e, nil
}

func (r *Repository) Delete(ctx context.Context, id uuid.UUID) error {
	_, err := r.DB.ExecContext(ctx, `DELETE FROM dive_log_entries WHERE id = $1`, id)
	return err
}

func (r *Repository) OriginalByHash(ctx context.Context, userID uuid.UUID, hash string) (uuid.UUID, error) {
	var id uuid.UUID
	err := r.DB.QueryRowContext(ctx, `SELECT id FROM dive_originals WHERE user_id = $1 AND sha256 = $2`, userID, hash).Scan(&id)
	return id, err
}

func (r *Repository) CreateOriginal(ctx context.Context, id, userID uuid.UUID, kind, format string, model *int, key string, size int, hash string) error {
	_, err := r.DB.ExecContext(ctx, `
		INSERT INTO dive_originals (id, user_id, kind, format, model, object_key, size_bytes, sha256)
		VALUES ($1, $2, $3, $4, $5, $6, $7, $8)
	`, id, userID, kind, format, model, key, size, hash)
	return err
}

// LinkOriginal points a dive at its original and returns the one it pointed at before; onlyIfEmpty keeps an existing link.
func (r *Repository) LinkOriginal(ctx context.Context, entryID, originalID uuid.UUID, onlyIfEmpty bool) (uuid.NullUUID, error) {
	var previous uuid.NullUUID
	err := r.DB.QueryRowContext(ctx, `
		UPDATE dive_log_entries e SET original_id = CASE WHEN $3::boolean AND old.original_id IS NOT NULL THEN old.original_id ELSE $2 END
		FROM (SELECT original_id FROM dive_log_entries WHERE id = $1 FOR UPDATE) old
		WHERE e.id = $1
		RETURNING old.original_id
	`, entryID, originalID, onlyIfEmpty).Scan(&previous)
	if errors.Is(err, sql.ErrNoRows) {
		return uuid.NullUUID{}, ErrNotFound
	}
	return previous, err
}

// OriginalOf is the original a dive points at, if any.
func (r *Repository) OriginalOf(ctx context.Context, entryID uuid.UUID) (uuid.NullUUID, error) {
	var id uuid.NullUUID
	err := r.DB.QueryRowContext(ctx, `SELECT original_id FROM dive_log_entries WHERE id = $1`, entryID).Scan(&id)
	if errors.Is(err, sql.ErrNoRows) {
		return uuid.NullUUID{}, nil
	}
	return id, err
}

// DeleteUnusedOriginals deletes those of ids no dive points to and returns their storage keys.
func (r *Repository) DeleteUnusedOriginals(ctx context.Context, ids []uuid.UUID) ([]string, error) {
	list := make([]string, len(ids))
	for i, id := range ids {
		list[i] = id.String()
	}
	rows, err := r.DB.QueryContext(ctx, `
		DELETE FROM dive_originals o
		WHERE o.id = ANY($1::uuid[]) AND NOT EXISTS (SELECT 1 FROM dive_log_entries e WHERE e.original_id = o.id)
		RETURNING o.object_key
	`, list)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	var keys []string
	for rows.Next() {
		var key string
		if err := rows.Scan(&key); err != nil {
			return nil, err
		}
		keys = append(keys, key)
	}
	return keys, rows.Err()
}
