package divelog

import (
	"bytes"
	"errors"
	"math"
	"sort"
	"time"

	"github.com/muktihari/fit/decoder"
	"github.com/muktihari/fit/profile/basetype"
	"github.com/muktihari/fit/profile/mesgdef"
	"github.com/muktihari/fit/profile/typedef"
	"github.com/muktihari/fit/profile/untyped/mesgnum"
)

var (
	ErrInvalidFIT   = errors.New("invalid FIT file")
	ErrNoDivesInFIT = errors.New("the FIT file has no dives")
)

// looksLikeFIT checks the header: its size byte, then ".FIT" at bytes 8-11.
func looksLikeFIT(data []byte) bool {
	return len(data) >= 14 && (data[0] == 12 || data[0] == 14) && bytes.Equal(data[8:12], []byte(".FIT"))
}

// parseFIT reads dives from a Garmin activity file: one per diving session, with its records as the profile.
func parseFIT(data []byte) ([]Entry, error) {
	dec := decoder.New(bytes.NewReader(data))
	var (
		sessions  []*mesgdef.Session
		records   []*mesgdef.Record
		summaries []*mesgdef.DiveSummary
		gases     []*mesgdef.DiveGas
		activity  *mesgdef.Activity
	)
	for dec.Next() {
		file, err := dec.Decode()
		if err != nil {
			return nil, ErrInvalidFIT
		}
		for i := range file.Messages {
			m := &file.Messages[i]
			switch m.Num {
			case mesgnum.Session:
				sessions = append(sessions, mesgdef.NewSession(m))
			case mesgnum.Record:
				records = append(records, mesgdef.NewRecord(m))
			case mesgnum.DiveSummary:
				summaries = append(summaries, mesgdef.NewDiveSummary(m))
			case mesgnum.DiveGas:
				gases = append(gases, mesgdef.NewDiveGas(m))
			case mesgnum.Activity:
				activity = mesgdef.NewActivity(m)
			}
		}
	}

	offset := fitUTCOffset(activity)
	mixes := fitGases(gases)
	var out []Entry
	for i, s := range sessions {
		if s.Sport != typedef.SportDiving || s.StartTime.IsZero() {
			continue
		}
		e := Entry{Source: SourceImported, DivedAt: s.StartTime, Gases: mixes, UTCOffsetMinutes: offset}
		elapsed := fitNumber(s.TotalElapsedTimeScaled())
		if elapsed != nil {
			minutes := int(math.Round(*elapsed / 60))
			e.DurationMinutes = &minutes
		}
		e.MaxDepthM, e.AvgDepthM = fitNumber(s.MaxDepthScaled()), fitNumber(s.AvgDepthScaled())
		if sum := fitSessionSummary(summaries, i); sum != nil {
			if d := fitNumber(sum.MaxDepthScaled()); d != nil {
				e.MaxDepthM = d
			}
			if d := fitNumber(sum.AvgDepthScaled()); d != nil {
				e.AvgDepthM = d
			}
		}
		if lat, lon := s.StartPositionLatDegrees(), s.StartPositionLongDegrees(); fitNumber(lat) != nil && fitNumber(lon) != nil {
			e.Latitude, e.Longitude = &lat, &lon
		}
		e.ProfileSamples = fitSamples(records, s.StartTime, elapsed)
		for _, p := range e.ProfileSamples {
			if p.TemperatureC != nil && (e.MinTemperatureC == nil || *p.TemperatureC < *e.MinTemperatureC) {
				t := *p.TemperatureC
				e.MinTemperatureC = &t
			}
		}
		if e.MinTemperatureC == nil && s.MinTemperature != basetype.Sint8Invalid {
			t := float64(s.MinTemperature)
			e.MinTemperatureC = &t
		}
		if e.MaxDepthM == nil {
			for _, p := range e.ProfileSamples {
				if e.MaxDepthM == nil || p.DepthM > *e.MaxDepthM {
					d := p.DepthM
					e.MaxDepthM = &d
				}
			}
		}
		out = append(out, e)
	}
	if len(out) == 0 {
		return nil, ErrNoDivesInFIT
	}
	return out, nil
}

// fitNumber turns the library's "invalid" NaN into nil.
func fitNumber(v float64) *float64 {
	if math.IsNaN(v) || math.IsInf(v, 0) {
		return nil
	}
	return &v
}

// fitUTCOffset is how far the watch's local clock was from UTC, to the nearest quarter hour.
func fitUTCOffset(a *mesgdef.Activity) *int {
	if a == nil || a.Timestamp.IsZero() || a.LocalTimestamp.IsZero() {
		return nil
	}
	minutes := int(math.Round(a.LocalTimestamp.Sub(a.Timestamp).Minutes()/15) * 15)
	if minutes < -14*60 || minutes > 14*60 {
		return nil
	}
	return &minutes
}

// fitSessionSummary is the dive summary written for the session at index i, if the watch wrote one.
func fitSessionSummary(summaries []*mesgdef.DiveSummary, i int) *mesgdef.DiveSummary {
	for _, s := range summaries {
		if s.ReferenceMesg == typedef.MesgNum(mesgnum.Session) && int(s.ReferenceIndex) == i {
			return s
		}
	}
	return nil
}

// fitGases keeps the gases the diver had switched on, in the watch's order.
func fitGases(gases []*mesgdef.DiveGas) []Gas {
	sort.SliceStable(gases, func(a, b int) bool { return gases[a].MessageIndex < gases[b].MessageIndex })
	var out []Gas
	for _, g := range gases {
		if g.Status != typedef.DiveGasStatusEnabled || g.OxygenContent == basetype.Uint8Invalid || g.OxygenContent == 0 || g.OxygenContent > 100 {
			continue
		}
		mix := Gas{O2: int(g.OxygenContent)}
		if g.HeliumContent != basetype.Uint8Invalid {
			mix.He = int(g.HeliumContent)
		}
		out = append(out, mix)
	}
	return out
}

// fitSamples are the session's records as offsets from its start, with deco stops only while in deco.
func fitSamples(records []*mesgdef.Record, start time.Time, elapsed *float64) []ProfileSample {
	var out []ProfileSample
	for _, r := range records {
		if r.Timestamp.Before(start) {
			continue
		}
		offset := r.Timestamp.Sub(start).Seconds()
		if elapsed != nil && offset > *elapsed {
			break
		}
		depth := fitNumber(r.DepthScaled())
		if depth == nil {
			continue
		}
		p := ProfileSample{OffsetSeconds: int(offset), DepthM: *depth}
		if r.Temperature != basetype.Sint8Invalid {
			t := float64(r.Temperature)
			p.TemperatureC = &t
		}
		if r.NdlTime != basetype.Uint32Invalid {
			if r.NdlTime > 0 {
				n := int(r.NdlTime)
				p.NDLSeconds = &n
			} else if stop := fitNumber(r.NextStopDepthScaled()); stop != nil && *stop > 0 {
				// No time left at depth and a stop to make: that is deco, not a safety stop.
				p.StopDepthM = stop
			}
		}
		if r.CnsLoad != basetype.Uint8Invalid {
			v := int(r.CnsLoad)
			p.CNSPercent = &v
		}
		if r.N2Load != basetype.Uint16Invalid {
			v := int(r.N2Load)
			p.N2LoadPercent = &v
		}
		if r.Po2 != basetype.Uint8Invalid {
			v := r.Po2Scaled()
			p.PPO2 = &v
		}
		out = append(out, p)
	}
	return cleanSamples(out, elapsed)
}
