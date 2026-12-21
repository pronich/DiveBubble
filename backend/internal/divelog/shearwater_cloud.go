package divelog

import (
	"bytes"
	"compress/gzip"
	"database/sql"
	"encoding/binary"
	"encoding/json"
	"io"
	"math"
	"slices"
	"strconv"
	"strings"
	"time"
)

// Shearwater Cloud: summary in dive_details, gzipped log in log_data ("sw-pnf" computer records or "sw-clouddb" JSON).

const (
	pnfRecordSize   = 32
	pnfDiveSample   = 0x01
	pnfOpening0     = 0x10
	pnfOpening4     = 0x14
	pnfOpening5     = 0x15
	pnfImperial     = 1
	feetToMeters    = 0.3048
	shearwaterStamp = "2006-01-02 15:04:05"
)

func parseShearwaterCloud(db *sql.DB) ([]Entry, error) {
	rows, err := db.Query(`
		SELECT CAST(d.DiveDate AS TEXT), d.Depth, d.DiveLengthTime, d.Location, d.Site, d.Buddy, d.Notes,
			l.format, l.data_bytes_1, l.data_bytes_2, l.calculated_values_from_samples
		FROM dive_details d LEFT JOIN log_data l ON l.log_id = d.DiveId
	`)
	if err != nil {
		return nil, ErrInvalidSQLite
	}
	defer rows.Close()

	var entries []Entry
	for rows.Next() {
		var date, depth, length, location, site, buddy, notes, format, calculated sql.NullString
		var log, extra []byte
		if err := rows.Scan(&date, &depth, &length, &location, &site, &buddy, &notes, &format, &log, &extra, &calculated); err != nil {
			continue // one bad row shouldn't sink the whole import
		}
		divedAt, err := time.Parse(shearwaterStamp, date.String)
		if err != nil {
			continue
		}

		// The computer knows no time zone, so the time is the dive site's own clock, as in the other files.
		e := Entry{DivedAt: divedAt, UTCOffsetMinutes: new(int)}
		if v, err := strconv.ParseFloat(strings.TrimSpace(depth.String), 64); err == nil && v > 0 {
			e.MaxDepthM = &v
		}
		var durationSecs *float64
		if v, err := strconv.ParseFloat(strings.TrimSpace(length.String), 64); err == nil && v > 0 {
			durationSecs = &v
			minutes := int(math.Round(v / 60))
			e.DurationMinutes = &minutes
		}
		country, region, _ := strings.Cut(strings.TrimSpace(location.String), " - ")
		if country != "" {
			e.Country = &country
		}
		if name := strings.TrimSpace(site.String); name != "" {
			e.SiteName = &name
		} else if region = strings.TrimSpace(region); region != "" {
			e.SiteName = &region
		}
		if name := strings.TrimSpace(buddy.String); name != "" {
			e.Buddies = []Buddy{{Name: name}}
		}
		if text := strings.TrimSpace(notes.String); text != "" {
			e.Notes = &text
		}

		var calc struct {
			AverageDepth *float64
			MinTemp      *float64
		}
		_ = json.Unmarshal([]byte(calculated.String), &calc)
		if calc.AverageDepth != nil && *calc.AverageDepth > 0 {
			e.AvgDepthM = calc.AverageDepth
		}

		var samples []ProfileSample
		imperial := false
		switch format.String {
		case "sw-pnf":
			samples, e.Gases, imperial = shearwaterPNFSamples(unpackShearwater(log))
		case "sw-clouddb":
			samples, e.Gases, imperial = shearwaterCloudSamples(unpackShearwater(log), unpackShearwater(extra))
		}
		samples = cleanSamples(samples, durationSecs)
		if len(samples) > 0 {
			e.ProfileSamples = samples
			deepest, coldest := 0.0, math.Inf(1)
			for _, s := range samples {
				deepest = math.Max(deepest, s.DepthM)
				if s.TemperatureC != nil {
					coldest = math.Min(coldest, *s.TemperatureC)
				}
			}
			// The summary's depth is finer than 10-second samples, but it is in feet for an imperial diver.
			if imperial || e.MaxDepthM == nil {
				e.MaxDepthM = &deepest
			}
			if !math.IsInf(coldest, 1) {
				e.MinTemperatureC = &coldest
			}
		}
		if e.MinTemperatureC == nil && calc.MinTemp != nil && *calc.MinTemp != 0 {
			e.MinTemperatureC = calc.MinTemp
		}
		entries = append(entries, e)
	}
	if err := rows.Err(); err != nil {
		return nil, err
	}
	if len(entries) == 0 {
		return nil, ErrInvalidSQLite
	}
	return entries, nil
}

// unpackShearwater strips the 4-byte length and gunzips; nil when it isn't packed that way.
func unpackShearwater(blob []byte) []byte {
	if len(blob) < 6 || blob[4] != 0x1f || blob[5] != 0x8b {
		return nil
	}
	r, err := gzip.NewReader(bytes.NewReader(blob[4:]))
	if err != nil {
		return nil
	}
	// Some blobs carry padding after the stream, which a multistream read would take for a second header.
	r.Multistream(false)
	out, err := io.ReadAll(io.LimitReader(r, 32<<20))
	if err != nil {
		return nil
	}
	return out
}

// shearwaterPNFSamples reads the computer's own records the way libdivecomputer does.
func shearwaterPNFSamples(data []byte) ([]ProfileSample, []Gas, bool) {
	opening := map[byte]int{}
	for off := 0; off+pnfRecordSize <= len(data); off += pnfRecordSize {
		if t := data[off]; t >= pnfOpening0 && t <= pnfOpening0+9 {
			opening[t] = off
		}
	}
	o0, ok := opening[pnfOpening0]
	if !ok {
		return nil, nil, false
	}
	imperial := data[o0+8] == pnfImperial
	intervalMs := 10000
	if o4, ok := opening[pnfOpening4]; ok && data[o4+16] >= 9 {
		if o5, ok := opening[pnfOpening5]; ok {
			if v := int(binary.BigEndian.Uint16(data[o5+23:])); v > 0 {
				intervalMs = v
			}
		}
	}

	var samples []ProfileSample
	var gases []Gas
	elapsedMs := 0
	for off := 0; off+pnfRecordSize <= len(data); off += pnfRecordSize {
		if data[off] != pnfDiveSample {
			continue
		}
		r := data[off+1:]
		elapsedMs += intervalMs
		depth := float64(binary.BigEndian.Uint16(r[0:])) / 10
		temp := float64(int8(r[13]))
		if temp < 0 {
			// The computer writes some sub-zero values offset by 102.
			temp = math.Min(temp+102, 0)
		}
		stop := float64(binary.BigEndian.Uint16(r[2:]))
		if imperial {
			depth *= feetToMeters
			stop *= feetToMeters
			temp = (temp - 32) * 5 / 9
		}
		s := ProfileSample{OffsetSeconds: elapsedMs / 1000, DepthM: math.Round(depth*10) / 10, TemperatureC: &temp}
		if stop > 0 {
			s.StopDepthM = &stop
		} else {
			ndl := int(r[9]) * 60
			s.NDLSeconds = &ndl
		}
		cns := int(r[22])
		s.CNSPercent = &cns
		// 255 while tissues are still loading: Shearwater shows no GF99 then.
		if gf := int(r[24]); gf != 0xFF {
			s.GF99 = &gf
		}
		samples = append(samples, s)
		if g := (Gas{O2: int(r[7]), He: int(r[8])}); g.O2 > 0 && !slices.Contains(gases, g) {
			gases = append(gases, g)
		}
	}
	return samples, gases, imperial
}

// shearwaterCloudSamples reads the JSON copy Shearwater Cloud made of older dives.
func shearwaterCloudSamples(header, records []byte) ([]ProfileSample, []Gas, bool) {
	var dive struct {
		ImperialUnits bool `json:"imperialUnits"`
		SampleRateMs  int  `json:"sampleRateMs"`
	}
	_ = json.Unmarshal(header, &dive)
	var rows []struct {
		CurrentTime    int     `json:"currentTime"`
		CurrentDepth   float64 `json:"currentDepth"`
		WaterTemp      float64 `json:"waterTemp"`
		CurrentNdl     int     `json:"currentNdl"`
		FirstStopDepth float64 `json:"firstStopDepth"`
		FractionO2     float64 `json:"fractionO2"`
		FractionHe     float64 `json:"fractionHe"`
		CNSPercent     *int    `json:"CNSPercent"`
		GF99           *int    `json:"gf99"`
	}
	if json.Unmarshal(records, &rows) != nil {
		return nil, nil, dive.ImperialUnits
	}

	rate := dive.SampleRateMs
	if rate <= 0 {
		rate = 10000
	}
	var samples []ProfileSample
	var gases []Gas
	for _, row := range rows {
		// Rows at time 0 are headers and events that also inflate currentTime, so time counts real samples.
		if row.CurrentTime <= 0 {
			continue
		}
		depth, stop, temp := row.CurrentDepth, row.FirstStopDepth, row.WaterTemp
		if dive.ImperialUnits {
			depth *= feetToMeters
			stop *= feetToMeters
			temp = (temp - 32) * 5 / 9
		}
		s := ProfileSample{OffsetSeconds: (len(samples) + 1) * rate / 1000, DepthM: math.Round(depth*10) / 10}
		// The first rows are written before the sensor settles and read 0.
		if row.WaterTemp != 0 {
			s.TemperatureC = &temp
		}
		if stop > 0 {
			s.StopDepthM = &stop
		} else {
			ndl := row.CurrentNdl * 60
			s.NDLSeconds = &ndl
		}
		s.CNSPercent = row.CNSPercent
		if row.GF99 != nil && *row.GF99 != 0xFF {
			s.GF99 = row.GF99
		}
		samples = append(samples, s)
		g := Gas{O2: int(math.Round(row.FractionO2 * 100)), He: int(math.Round(row.FractionHe * 100))}
		if g.O2 > 0 && !slices.Contains(gases, g) {
			gases = append(gases, g)
		}
	}
	return samples, gases, dive.ImperialUnits
}
