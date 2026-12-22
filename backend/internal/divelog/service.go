package divelog

import (
	"context"
	"errors"
	"log"
	"math"
	"regexp"
	"slices"
	"strings"
	"time"

	"github.com/google/uuid"
)

var ErrInvalidArgument = errors.New("invalid argument")
var ErrForbidden = errors.New("not your dive log entry")

type Service struct {
	Repo *Repository
	// OnProposed is told when buddies were newly suggested a diver's dive.
	OnProposed func(ctx context.Context, from uuid.UUID, e Entry, to []uuid.UUID)
	// OnBuddyRequested is told when a diver asks someone to be their buddy.
	OnBuddyRequested func(ctx context.Context, from, to uuid.UUID)
	// OnChanged is told whose dive log or buddies just changed because of someone else, so their open app can refresh.
	OnChanged func(ctx context.Context, userIDs ...uuid.UUID)
	// Originals stores what dives were read from; nil keeps nothing.
	Originals Vault
}

func NewService(repo *Repository) *Service {
	return &Service{Repo: repo}
}

type CreateManualInput struct {
	// ID is chosen by the app for dives saved offline, so sending the same dive twice can't create two; nil lets the server pick.
	ID              *uuid.UUID
	DivedAt         time.Time
	MaxDepthM       *float64
	DurationMinutes *int
	MinTemperatureC *float64
	Country         *string
	SiteName        *string
	Notes           *string
	// UTCOffsetMinutes is optional: app versions before it simply don't send one.
	UTCOffsetMinutes *int
	Gases            []Gas
	Buddies          []Buddy
	// Computer is nil for a dive typed in by hand.
	Computer *ComputerData
	// GroupID joins the dive to buddies' entries of the same dive.
	GroupID *uuid.UUID
	// SharedByUserID is whose QR or suggestion it came from.
	SharedByUserID *uuid.UUID
}

// ComputerData is what the app read from a dive computer, beyond the fields a diver can edit.
type ComputerData struct {
	DiveID         string
	AvgDepthM      *float64
	ProfileSamples []ProfileSample
	// ChartVersion is the app's; an app before 2.1 sends none.
	ChartVersion *int
}

// maxSamples is far above a real dive: ten hours at one point every two seconds.
const maxSamples = 18000

func (c *ComputerData) valid() bool {
	return c == nil || (c.DiveID != "" && len(c.DiveID) <= 100 && len(c.ProfileSamples) <= maxSamples)
}

// cleanBuddies drops blank and repeated names and people.
func cleanBuddies(in []Buddy) []Buddy {
	var out []Buddy
	for _, b := range in {
		name := strings.TrimSpace(b.Name)
		same := func(o Buddy) bool {
			if b.UserID != nil || o.UserID != nil {
				return b.UserID != nil && o.UserID != nil && *o.UserID == *b.UserID
			}
			return strings.EqualFold(o.Name, name)
		}
		if name == "" || len(name) > 100 || slices.ContainsFunc(out, same) {
			continue
		}
		out = append(out, Buddy{Name: name, UserID: b.UserID})
	}
	return out
}

func validGases(gases []Gas) bool {
	for _, g := range gases {
		if g.O2 < 1 || g.He < 0 || g.O2+g.He > 100 {
			return false
		}
	}
	return true
}

// cleanText trims whitespace and turns an empty result into nil, shared by Country/SiteName across create/update so an all-whitespace input is stored as "not set" rather than an empty string.
func cleanText(s *string) *string {
	if s == nil {
		return nil
	}
	trimmed := strings.TrimSpace(*s)
	if trimmed == "" {
		return nil
	}
	if looksLikeInternalID(trimmed) {
		return nil
	}
	return &trimmed
}

// Some dive computer export tools (Oceanic+ among them) write their own internal site record key into UDDF's site name field instead of the diver-facing name (e.g. "site_6a8ade1b7070f27" or a bare UUID), so treat anything matching that shape as no site name at all.
var internalIDPattern = regexp.MustCompile(`(?i)^[a-z]*_?[0-9a-f]{10,}$`)
var uuidPattern = regexp.MustCompile(`(?i)^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$`)

func looksLikeInternalID(s string) bool {
	return internalIDPattern.MatchString(s) || uuidPattern.MatchString(s)
}

// CreateManual adds one dive, typed in or read from a computer by the app; a colliding re-typed timestamp surfaces as a genuine error (onConflictSkip=false) rather than silently vanishing like an import's dedup.
func (s *Service) CreateManual(ctx context.Context, userID uuid.UUID, input CreateManualInput) (Entry, error) {
	if input.DivedAt.IsZero() || !validGases(input.Gases) || !input.Computer.valid() {
		return Entry{}, ErrInvalidArgument
	}
	if input.ID != nil {
		_, err := s.Repo.GetByID(ctx, *input.ID)
		if err == nil {
			// A resend after a lost reply: the latest values win.
			return s.Update(ctx, *input.ID, userID, UpdateInput{
				DivedAt: input.DivedAt, MaxDepthM: input.MaxDepthM, DurationMinutes: input.DurationMinutes,
				MinTemperatureC: input.MinTemperatureC, Country: input.Country, SiteName: input.SiteName,
				Notes: input.Notes, Gases: &input.Gases, Buddies: &input.Buddies, Computer: input.Computer,
				Group: groupChange(input.GroupID),
			})
		}
		if !errors.Is(err, ErrNotFound) {
			return Entry{}, err
		}
	}
	e := Entry{
		UserID:          userID,
		Source:          SourceManual,
		DivedAt:         input.DivedAt,
		MaxDepthM:       input.MaxDepthM,
		DurationMinutes: input.DurationMinutes,
		MinTemperatureC: input.MinTemperatureC,
		Country:         cleanText(input.Country),
		SiteName:        cleanText(input.SiteName),
		Notes:           input.Notes,

		UTCOffsetMinutes: input.UTCOffsetMinutes,
		Gases:            input.Gases,
		Buddies:          cleanBuddies(input.Buddies),
	}
	if input.ID != nil {
		e.ID = *input.ID
	}
	if c := input.Computer; c != nil {
		e.Source, e.ComputerDiveID, e.AvgDepthM, e.ProfileSamples = SourceImported, &c.DiveID, c.AvgDepthM, c.ProfileSamples
		e.ChartVersion = c.ChartVersion
	}
	if input.GroupID != nil {
		e.GroupID = uuid.NullUUID{UUID: *input.GroupID, Valid: true}
	}
	if by := input.SharedByUserID; by != nil && *by != userID {
		// The sharer may not have synced yet, but their account must exist.
		if ok, err := s.Repo.userExists(ctx, *by); err != nil {
			return Entry{}, err
		} else if ok {
			e.SharedByUserID = uuid.NullUUID{UUID: *by, Valid: true}
		}
	}
	created, _, err := s.Repo.Create(ctx, e, false)
	if err != nil {
		return Entry{}, err
	}
	return s.afterSaved(ctx, created, created.GroupID.Valid), nil
}

// afterSaved never fails a save that is already stored: a retry would only hit the dive's own time.
func (s *Service) afterSaved(ctx context.Context, e Entry, joined bool) Entry {
	out, err := s.afterSave(ctx, e, joined)
	if err != nil {
		log.Printf("dive log: after saving %s: %v", e.ID, err)
		return e
	}
	return out
}

func groupChange(id *uuid.UUID) *uuid.NullUUID {
	if id == nil {
		return nil
	}
	return &uuid.NullUUID{UUID: *id, Valid: true}
}

// ImportResult reports what an UDDF import did, letting the app surface "N new, M already logged" rather than assuming every dive in the file was fresh.
type ImportResult struct {
	Imported int
	Skipped  int
	// Completed dives were in the log without a chart and got the file's.
	Completed int
}

// addChart completes a dive the log has without a chart. The time moves to the computer's, in the zone the log knew.
type chartOutcome int

const (
	// chartOther: the file's dive has no chart, or it came from another computer.
	chartOther chartOutcome = iota
	// chartSame: the stored chart is this very recording, already as full.
	chartSame
	chartAdded
)

func (s *Service) addChart(ctx context.Context, existing DiveShape, e Entry) (chartOutcome, error) {
	if len(e.ProfileSamples) == 0 {
		return chartOther, nil
	}
	if existing.HasChart {
		return s.refreshChart(ctx, existing.ID, e.ProfileSamples)
	}
	start := wallClock(e)
	if (e.UTCOffsetMinutes == nil || *e.UTCOffsetMinutes == 0) && existing.UTCOffsetMinutes != nil {
		e.UTCOffsetMinutes = existing.UTCOffsetMinutes
		e.DivedAt = start.Add(-time.Duration(*existing.UTCOffsetMinutes) * time.Minute)
	}
	added, err := s.Repo.AddChart(ctx, existing.ID, e)
	if !added {
		return chartOther, err
	}
	return chartAdded, err
}

// refreshChart takes a newer read of the very same chart when it carries computer values the stored one lacks (a dive imported before CNS and GF99 were kept).
func (s *Service) refreshChart(ctx context.Context, id uuid.UUID, samples []ProfileSample) (chartOutcome, error) {
	old, err := s.Repo.GetByID(ctx, id)
	if err != nil {
		return chartOther, err
	}
	if !sameRecording(old.ProfileSamples, samples) {
		return chartOther, nil
	}
	if computerValues(samples) <= computerValues(old.ProfileSamples) {
		return chartSame, nil
	}
	return chartAdded, s.Repo.ReplaceSamples(ctx, id, samples)
}

// sameRecording: one computer's chart read twice, not a second computer on the same dive.
func sameRecording(a, b []ProfileSample) bool {
	if len(a) != len(b) {
		return false
	}
	for i := range a {
		if a[i].OffsetSeconds != b[i].OffsetSeconds || math.Abs(a[i].DepthM-b[i].DepthM) > 0.15 {
			return false
		}
	}
	return true
}

func computerValues(samples []ProfileSample) int {
	n := 0
	for _, s := range samples {
		for _, set := range []bool{s.CNSPercent != nil, s.PPO2 != nil, s.GF99 != nil, s.N2LoadPercent != nil} {
			if set {
				n++
			}
		}
	}
	return n
}

// wallClock is the dive's start as the diver's watch showed it.
func wallClock(e Entry) time.Time {
	offset := 0
	if e.UTCOffsetMinutes != nil {
		offset = *e.UTCOffsetMinutes
	}
	return e.DivedAt.UTC().Add(time.Duration(offset) * time.Minute)
}

// DiveShape is what tells two records of one dive apart from two dives: start, depth and length.
type DiveShape struct {
	ID               uuid.UUID
	HasChart         bool
	UTCOffsetMinutes *int
	Start            time.Time
	MaxDepthM        *float64
	DurationMinutes  *int
}

const (
	// Exports of one computer differ by seconds or a rounded minute.
	sameClockWindow = 3 * time.Minute
	// Two computers on one dive can disagree on the time by this much (a watch drifting for years).
	otherComputerWindow = 20 * time.Minute
)

// SameDive: nearly the same start, or a close start with matching length and depth (two computers, one dive).
func SameDive(a, b DiveShape) bool {
	gap := a.Start.Sub(b.Start).Abs()
	if gap <= sameClockWindow {
		return true
	}
	if gap > otherComputerWindow || a.DurationMinutes == nil || b.DurationMinutes == nil {
		return false
	}
	// The two must overlap in time: a diver can't be on two dives at once.
	if gap >= time.Duration(min(*a.DurationMinutes, *b.DurationMinutes))*time.Minute {
		return false
	}
	near := func(x, y, absolute, share float64) bool {
		return math.Abs(x-y) <= math.Max(absolute, share*math.Max(x, y))
	}
	if !near(float64(*a.DurationMinutes), float64(*b.DurationMinutes), 5, 0.15) {
		return false
	}
	return a.MaxDepthM == nil || b.MaxDepthM == nil || near(*a.MaxDepthM, *b.MaxDepthM, 2, 0.10)
}

// Import sniffs the file's actual content (not its filename/extension, since Diving Log 6's SQLite export is literally named ".sql") to pick a parser, then silently skips any dive this diver already has (see SameDive) so re-exporting "everything" (even from a different tool) doesn't create duplicates.
func (s *Service) Import(ctx context.Context, userID uuid.UUID, data []byte) (ImportResult, error) {
	entries, err := parseImportFile(data)
	if err != nil {
		return ImportResult{}, err
	}

	var original uuid.NullUUID
	if s.Originals != nil && len(entries) > 0 {
		// The import goes on without it: the dives matter more than their file.
		if id, err := s.keepOriginal(ctx, userID, OriginalFile, fileFormat(data), nil, data); err != nil {
			log.Printf("divelog: could not keep imported file: %v", err)
		} else {
			original = uuid.NullUUID{UUID: id, Valid: true}
		}
	}
	// Originals that may have lost their last dive here, this file's included.
	var replaced []uuid.UUID
	if original.Valid {
		replaced = append(replaced, original.UUID)
	}
	link := func(id uuid.UUID, onlyIfEmpty bool) error {
		if !original.Valid {
			return nil
		}
		previous, err := s.Repo.LinkOriginal(ctx, id, original.UUID, onlyIfEmpty)
		if previous.Valid {
			replaced = append(replaced, previous.UUID)
		}
		return err
	}
	defer func() { s.dropUnused(ctx, replaced...) }()

	var result ImportResult
	for _, e := range entries {
		e.UserID = userID
		e.Source = SourceImported
		version := CurrentChartVersion
		e.ChartVersion = &version
		e.SiteName = cleanText(e.SiteName)
		e.Country = cleanText(e.Country)

		mine := DiveShape{Start: wallClock(e), MaxDepthM: e.MaxDepthM, DurationMinutes: e.DurationMinutes}
		offset := 0
		if e.UTCOffsetMinutes != nil {
			offset = *e.UTCOffsetMinutes
		}
		nearby, err := s.Repo.NearbyDives(ctx, userID, mine.Start, offset, otherComputerWindow)
		if err != nil {
			return result, err
		}
		if i := slices.IndexFunc(nearby, func(d DiveShape) bool { return SameDive(mine, d) }); i >= 0 {
			outcome, err := s.addChart(ctx, nearby[i], e)
			if err != nil {
				return result, err
			}
			switch outcome {
			case chartAdded:
				result.Completed++
				err = link(nearby[i].ID, false)
			case chartSame:
				result.Skipped++
				err = link(nearby[i].ID, true)
			default:
				result.Skipped++
			}
			if err != nil {
				return result, err
			}
			continue
		}

		created, inserted, err := s.Repo.Create(ctx, e, true)
		if err != nil {
			return result, err
		}
		if !inserted {
			result.Skipped++
			continue
		}
		result.Imported++
		if err := link(created.ID, false); err != nil {
			return result, err
		}
	}
	return result, nil
}

func (s *Service) ListByUser(ctx context.Context, userID uuid.UUID) ([]Entry, error) {
	return s.Repo.ListByUser(ctx, userID)
}

func (s *Service) GetByID(ctx context.Context, id uuid.UUID) (Entry, error) {
	return s.Repo.GetByID(ctx, id)
}

// UpdateInput mirrors CreateManualInput; the app always sends the full set of editable fields on update, including for an imported entry where only SiteName/Notes are actually exposed as editable in the UI.
type UpdateInput struct {
	DivedAt         time.Time
	MaxDepthM       *float64
	DurationMinutes *int
	MinTemperatureC *float64
	Country         *string
	SiteName        *string
	Notes           *string
	// Nil leaves them as they are: app versions before these fields don't send them.
	Gases   *[]Gas
	Buddies *[]Buddy
	// Nil leaves the computer's data as it is.
	Computer *ComputerData
	// Nil leaves the group as it is; an invalid NullUUID leaves the group.
	Group *uuid.NullUUID
}

// Update is owner-only like Delete, touching Source and ProfileSamples only when the app brings data from a dive computer.
func (s *Service) Update(ctx context.Context, id, callerUserID uuid.UUID, input UpdateInput) (Entry, error) {
	existing, err := s.ownEntry(ctx, id, callerUserID)
	if err != nil {
		return Entry{}, err
	}
	if input.DivedAt.IsZero() || (input.Gases != nil && !validGases(*input.Gases)) || !input.Computer.valid() {
		return Entry{}, ErrInvalidArgument
	}
	existing.DivedAt = input.DivedAt
	existing.MaxDepthM = input.MaxDepthM
	existing.DurationMinutes = input.DurationMinutes
	existing.MinTemperatureC = input.MinTemperatureC
	existing.Country = cleanText(input.Country)
	existing.SiteName = cleanText(input.SiteName)
	existing.Notes = input.Notes
	if input.Gases != nil {
		existing.Gases = *input.Gases
	}
	if input.Buddies != nil {
		existing.Buddies = cleanBuddies(*input.Buddies)
	}
	before := existing.GroupID
	if input.Group != nil {
		existing.GroupID = *input.Group
	}
	updated, err := s.Repo.Update(ctx, id, existing)
	if err == nil && input.Computer != nil {
		updated, err = s.Repo.SetComputerData(ctx, id, *input.Computer)
	}
	if err != nil {
		return Entry{}, err
	}
	return s.afterSaved(ctx, updated, updated.GroupID.Valid && updated.GroupID != before), nil
}

// Delete is owner-only, since a dive log is personal with no "any participant" concept to extend it to, unlike a trip expense.
func (s *Service) Delete(ctx context.Context, id, callerUserID uuid.UUID) error {
	if _, err := s.ownEntry(ctx, id, callerUserID); err != nil {
		return err
	}
	original, err := s.Repo.OriginalOf(ctx, id)
	if err != nil {
		return err
	}
	if err := s.Repo.Delete(ctx, id); err != nil {
		return err
	}
	if original.Valid {
		s.dropUnused(ctx, original.UUID)
	}
	return nil
}

// CheckOwner lets a handler refuse before it stores an uploaded file.
func (s *Service) CheckOwner(ctx context.Context, id, callerUserID uuid.UUID) error {
	_, err := s.ownEntry(ctx, id, callerUserID)
	return err
}

// SetPhoto replaces the dive's photo, or removes it when url is nil.
func (s *Service) SetPhoto(ctx context.Context, id, callerUserID uuid.UUID, url *string) (Entry, error) {
	if _, err := s.ownEntry(ctx, id, callerUserID); err != nil {
		return Entry{}, err
	}
	return s.Repo.SetPhoto(ctx, id, url)
}

func (s *Service) ownEntry(ctx context.Context, id, callerUserID uuid.UUID) (Entry, error) {
	e, err := s.Repo.GetByID(ctx, id)
	if err != nil {
		return Entry{}, err
	}
	if e.UserID != callerUserID {
		return Entry{}, ErrForbidden
	}
	return e, nil
}
