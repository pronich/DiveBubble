package divelog

import (
	"time"

	"github.com/google/uuid"
)

type Source string

const (
	SourceManual   Source = "manual"
	SourceImported Source = "imported"
)

// ProfileSample is one point on the depth/temperature graph, present only on imported entries since manual ones have no instrument data to build it from.
// CurrentChartVersion: 2 added CNS, GF99, ppO2 and N2 load. Bump it when a chart keeps more, so older reads can be refreshed.
const CurrentChartVersion = 2

type ProfileSample struct {
	OffsetSeconds int      `json:"offsetSeconds"`
	DepthM        float64  `json:"depthM"`
	TemperatureC  *float64 `json:"temperatureC,omitempty"`
	// NDLSeconds is nil while in deco and when the computer gave no value.
	NDLSeconds *int `json:"ndlSeconds,omitempty"`
	// StopDepthM is the mandatory deco stop at this moment; safety stops are never stored here.
	StopDepthM *float64 `json:"stopDepthM,omitempty"`
	// CNSPercent, PPO2, GF99 and N2LoadPercent are kept only when the computer wrote them, never computed here.
	CNSPercent *int     `json:"cnsPercent,omitempty"`
	PPO2       *float64 `json:"ppo2,omitempty"`
	GF99       *int     `json:"gf99,omitempty"`
	// N2LoadPercent is Garmin's own tissue loading, not the same thing as GF99.
	N2LoadPercent *int `json:"n2LoadPercent,omitempty"`
}

// Buddy is a name the diver typed in, or someone from their buddy list when UserID is set.
type Buddy struct {
	Name   string     `json:"name"`
	UserID *uuid.UUID `json:"userId,omitempty"`
}

// Gas is a breathing mix in whole percent.
type Gas struct {
	O2 int `json:"o2"`
	He int `json:"he"`
}

type Entry struct {
	ID              uuid.UUID
	UserID          uuid.UUID
	TripID          uuid.NullUUID
	Source          Source
	DivedAt         time.Time
	MaxDepthM       *float64
	AvgDepthM       *float64
	DurationMinutes *int
	MinTemperatureC *float64
	Country         *string
	SiteName        *string
	Latitude        *float64
	Longitude       *float64
	Notes           *string
	ProfileSamples  []ProfileSample
	Gases           []Gas
	Buddies         []Buddy
	PhotoURL        *string
	// ComputerDiveID names the dive on the diver's computer; nil unless the app read it from one.
	ComputerDiveID *string
	// ChartVersion says which chart values were kept when it was read; nil is before version 2.
	ChartVersion *int
	// UTCOffsetMinutes is the dive site's clock offset; nil when unknown (older rows).
	UTCOffsetMinutes *int
	// GroupID joins the entries of people who dived together.
	GroupID uuid.NullUUID
	// SharedByUserID is whose QR or suggestion this dive came from.
	SharedByUserID uuid.NullUUID
	CreatedAt      time.Time
}

// GroupMember is someone else's entry in the same dive group.
type GroupMember struct {
	EntryID   uuid.UUID
	UserID    uuid.UUID
	Name      string
	AvatarURL *string
}
