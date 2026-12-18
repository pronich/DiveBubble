package profile

import (
	"database/sql"
	"strings"
	"time"

	"github.com/google/uuid"
)

type Profile struct {
	UserID                uuid.UUID
	DisplayName           sql.NullString
	AvatarURL             sql.NullString
	Location              sql.NullString
	Bio                   sql.NullString
	DiveCount             int
	CertificationLevel    sql.NullString
	CertificationAgency   sql.NullString
	CertificationNumber   sql.NullString
	CertificationPhotoURL sql.NullString
	CertificationVerified bool
	Languages             string // comma-separated, e.g. "English, Russian"
	MemberSince           time.Time
	IsProductObserver     bool
	ProfileVisibility     string // "buddies" | "link"
	LogVisibility         string // "private" | "buddies"
	LinkName              sql.NullString
}

const (
	ProfileForBuddies = "buddies"
	ProfileForLink    = "link"
	LogPrivate        = "private"
	LogForBuddies     = "buddies"
)

// NameInLinks is what browsers and links show: the chosen link name, or the first word of the display name.
func (p Profile) NameInLinks() string {
	if p.LinkName.Valid && strings.TrimSpace(p.LinkName.String) != "" {
		return strings.TrimSpace(p.LinkName.String)
	}
	if f := strings.Fields(p.DisplayName.String); len(f) > 0 {
		return f[0]
	}
	return ""
}
