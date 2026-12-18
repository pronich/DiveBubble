package profile

import (
	"context"
	"database/sql"
	"time"

	"github.com/google/uuid"
)

type Repository struct {
	DB *sql.DB
}

func NewRepository(db *sql.DB) *Repository {
	return &Repository{DB: db}
}

const profileColumns = `id, display_name, avatar_url, location, bio, dive_count, certification_level, certification_agency, certification_number, certification_photo_url, certification_verified, languages, created_at, is_product_observer, profile_visibility, log_visibility, link_name`

func scanProfile(row interface{ Scan(...any) error }) (Profile, error) {
	var p Profile
	err := row.Scan(
		&p.UserID, &p.DisplayName, &p.AvatarURL, &p.Location, &p.Bio,
		&p.DiveCount, &p.CertificationLevel, &p.CertificationAgency, &p.CertificationNumber,
		&p.CertificationPhotoURL, &p.CertificationVerified, &p.Languages, &p.MemberSince,
		&p.IsProductObserver, &p.ProfileVisibility, &p.LogVisibility, &p.LinkName,
	)
	return p, err
}

func (r *Repository) Get(ctx context.Context, userID uuid.UUID) (Profile, error) {
	row := r.DB.QueryRowContext(ctx, `SELECT `+profileColumns+` FROM users WHERE id = $1`, userID)
	return scanProfile(row)
}

// IsActive is false for an unknown or deleted account.
func (r *Repository) IsActive(ctx context.Context, userID uuid.UUID) (bool, error) {
	var active bool
	err := r.DB.QueryRowContext(ctx, `SELECT EXISTS (SELECT 1 FROM users WHERE id = $1 AND deleted_at IS NULL)`, userID).Scan(&active)
	return active, err
}

// UpdateParams uses pointers so a nil field is left unchanged rather than cleared.
type UpdateParams struct {
	DisplayName           *string
	AvatarURL             *string
	Location              *string
	Bio                   *string
	DiveCount             *int
	CertificationLevel    *string
	CertificationAgency   *string
	CertificationNumber   *string
	CertificationPhotoURL *string
	CertificationVerified *bool
	Languages             *string
	ProfileVisibility     *string
	LogVisibility         *string
	// An empty string clears it back to the default.
	LinkName *string
}

func (r *Repository) Update(ctx context.Context, userID uuid.UUID, params UpdateParams) (Profile, error) {
	row := r.DB.QueryRowContext(ctx, `
		UPDATE users SET
			display_name = COALESCE($2, display_name),
			avatar_url = COALESCE($3, avatar_url),
			location = COALESCE($4, location),
			bio = COALESCE($5, bio),
			dive_count = COALESCE($6, dive_count),
			certification_level = COALESCE($7, certification_level),
			certification_agency = COALESCE($8, certification_agency),
			certification_number = COALESCE($9, certification_number),
			certification_photo_url = COALESCE($10, certification_photo_url),
			certification_verified = COALESCE($11, certification_verified),
			languages = COALESCE($12, languages),
			profile_visibility = COALESCE($13, profile_visibility),
			log_visibility = COALESCE($14, log_visibility),
			link_name = CASE WHEN $15::text IS NULL THEN link_name ELSE NULLIF(btrim($15::text), '') END
		WHERE id = $1
		RETURNING `+profileColumns,
		userID, params.DisplayName, params.AvatarURL, params.Location, params.Bio,
		params.DiveCount, params.CertificationLevel, params.CertificationAgency,
		params.CertificationNumber, params.CertificationPhotoURL, params.CertificationVerified,
		params.Languages, params.ProfileVisibility, params.LogVisibility, params.LinkName,
	)
	return scanProfile(row)
}

// ClearAvatar exists because UpdateParams' COALESCE pattern can never null the column back out (nil there means "don't touch it"); no physical file is deleted here, same "DB is source of truth" stance as trip.RemovePhoto/certification.Delete.
func (r *Repository) ClearAvatar(ctx context.Context, userID uuid.UUID) (Profile, error) {
	row := r.DB.QueryRowContext(ctx, `
		UPDATE users SET avatar_url = NULL WHERE id = $1
		RETURNING `+profileColumns,
		userID,
	)
	return scanProfile(row)
}

// LoggedDiveCount is how many dives the diver has in their log, on top of the self-reported dive_count.
func (r *Repository) LoggedDiveCount(ctx context.Context, userID uuid.UUID) (int, error) {
	var n int
	err := r.DB.QueryRowContext(ctx, `SELECT count(*) FROM dive_log_entries WHERE user_id = $1`, userID).Scan(&n)
	return n, err
}

// LogStats are the log figures a public profile shows.
type LogStats struct {
	MaxDepthM  *float64
	LastDiveAt *time.Time
}

func (r *Repository) LogStats(ctx context.Context, userID uuid.UUID) (LogStats, error) {
	var s LogStats
	var last sql.NullTime
	err := r.DB.QueryRowContext(ctx, `SELECT max(max_depth_m), max(dived_at) FROM dive_log_entries WHERE user_id = $1`, userID).Scan(&s.MaxDepthM, &last)
	if last.Valid {
		s.LastDiveAt = &last.Time
	}
	return s, err
}

// PublicCertification is one card as a public profile lists it: no numbers, no photos.
type PublicCertification struct {
	Name   string
	Agency *string
}

func (r *Repository) PublicCertifications(ctx context.Context, userID uuid.UUID) ([]PublicCertification, error) {
	rows, err := r.DB.QueryContext(ctx, `
		SELECT CASE WHEN specialty = 'Other' AND custom_label IS NOT NULL THEN custom_label ELSE specialty END, agency
		FROM specialty_certifications WHERE user_id = $1 ORDER BY created_at
	`, userID)
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	var out []PublicCertification
	for rows.Next() {
		var c PublicCertification
		if err := rows.Scan(&c.Name, &c.Agency); err != nil {
			return nil, err
		}
		out = append(out, c)
	}
	return out, rows.Err()
}
