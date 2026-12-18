package divelog

import (
	"database/sql"
	"errors"
	"math"
	"os"
	"regexp"
	"strconv"
	"strings"
	"time"

	_ "modernc.org/sqlite"
)

var ErrInvalidSQLite = errors.New("could not read this SQLite dive log: expected Diving Log 6 or Shearwater Cloud")

// parseSQLite tells the two SQLite logs it reads apart by their tables.
func parseSQLite(data []byte) ([]Entry, error) {
	tmp, err := os.CreateTemp("", "divelog-import-*.sqlite")
	if err != nil {
		return nil, err
	}
	defer os.Remove(tmp.Name())
	defer tmp.Close()
	if _, err := tmp.Write(data); err != nil {
		return nil, err
	}
	if err := tmp.Close(); err != nil {
		return nil, err
	}
	db, err := sql.Open("sqlite", tmp.Name())
	if err != nil {
		return nil, err
	}
	defer db.Close()

	var shearwater bool
	if err := db.QueryRow(`SELECT COUNT(*) > 0 FROM sqlite_master WHERE type = 'table' AND name = 'dive_details'`).Scan(&shearwater); err != nil {
		return nil, ErrInvalidSQLite
	}
	if shearwater {
		return parseShearwaterCloud(db)
	}
	return parseDivingLogSQLite(db)
}

// parseDivingLogSQLite reads a Diving Log 6 export, which is an actual SQLite database despite some versions naming it ".sql" (see parseImportFile's magic-byte sniff).
func parseDivingLogSQLite(db *sql.DB) ([]Entry, error) {
	rows, err := db.Query(`
		SELECT l.Divedate, l.Entrytime, l.Country, l.Place, l.Divetime, l.Depth, l.DepthAvg, l.Watertemp,
			l.Profile, l.Profile2, l.ProfileInt, l.O2, l.He, p.Lat, p.Lon
		FROM Logbook l LEFT JOIN Place p ON p.ID = l.PlaceID
	`)
	if err != nil {
		// Exports without gas columns or a Place table still have the dives themselves.
		rows, err = db.Query(`
			SELECT Divedate, Entrytime, Country, Place, Divetime, Depth, DepthAvg, Watertemp,
				Profile, Profile2, ProfileInt, NULL, NULL, NULL, NULL
			FROM Logbook
		`)
	}
	if err != nil {
		return nil, ErrInvalidSQLite
	}
	defer rows.Close()

	var entries []Entry
	for rows.Next() {
		var divedate string
		var entrytime, country, place, profile, profile2 sql.NullString
		var divetime, depth, depthAvg, watertemp sql.NullFloat64
		var profileInt sql.NullInt64
		var o2, he sql.NullFloat64
		var lat, lon sql.NullString
		if err := rows.Scan(
			&divedate, &entrytime, &country, &place, &divetime, &depth, &depthAvg, &watertemp,
			&profile, &profile2, &profileInt, &o2, &he, &lat, &lon,
		); err != nil {
			continue // one malformed row shouldn't sink the whole import
		}

		timeStr := "00:00"
		if entrytime.Valid && entrytime.String != "" {
			timeStr = entrytime.String
		}
		divedAt, err := time.Parse("2006-01-02 15:04", divedate+" "+timeStr)
		if err != nil {
			continue
		}

		e := Entry{DivedAt: divedAt, UTCOffsetMinutes: new(int)} // the file has the dive site's own clock, no zone
		if depth.Valid {
			v := depth.Float64
			e.MaxDepthM = &v
		}
		if depthAvg.Valid {
			v := depthAvg.Float64
			e.AvgDepthM = &v
		}
		if divetime.Valid {
			minutes := int(divetime.Float64)
			e.DurationMinutes = &minutes
		}
		if watertemp.Valid {
			v := watertemp.Float64
			e.MinTemperatureC = &v
		}
		if country.Valid && country.String != "" {
			v := country.String
			e.Country = &v
		}
		if place.Valid && place.String != "" {
			v := place.String
			e.SiteName = &v
		}
		if o2.Valid && o2.Float64 > 0 && o2.Float64 <= 100 {
			e.Gases = []Gas{{O2: int(math.Round(o2.Float64)), He: int(math.Round(he.Float64))}}
		}
		if la, ok := parseDegrees(lat.String); ok {
			if lo, ok := parseDegrees(lon.String); ok {
				e.Latitude, e.Longitude = &la, &lo
			}
		}

		if samples := decodeDivingLogProfile(profile.String, profile2.String, int(profileInt.Int64)); samples != nil {
			e.ProfileSamples = samples
			// The decoded curve is preferred over the summary columns whenever available, since it's more precise than the single averaged Watertemp reading and fills gaps where DepthAvg is often NULL for watch-sourced dives.
			var depthSum, minTemp float64
			var minTempSet bool
			for _, s := range samples {
				depthSum += s.DepthM
				if s.TemperatureC != nil && (!minTempSet || *s.TemperatureC < minTemp) {
					minTemp = *s.TemperatureC
					minTempSet = true
				}
			}
			avg := depthSum / float64(len(samples))
			e.AvgDepthM = &avg
			if minTempSet {
				e.MinTemperatureC = &minTemp
			}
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

// decodeDivingLogProfile decodes Diving Log 6's undocumented sample encoding, reverse-engineered by cross-checking against its own summary columns: Profile is 12-character chunks with a 4-character depth in decimeters, Profile2 is 11-character chunks with a 2-character temperature in whole Celsius (0 meaning no sensor), and it returns nil on any chunk-width/count/interval mismatch so the dive falls back to summary stats with no graph.
func decodeDivingLogProfile(profile, profile2 string, intervalSeconds int) []ProfileSample {
	const depthChunkWidth = 12
	const tempChunkWidth = 11
	if intervalSeconds <= 0 || len(profile) == 0 || len(profile)%depthChunkWidth != 0 {
		return nil
	}
	n := len(profile) / depthChunkWidth

	hasTemp := len(profile2) > 0 && len(profile2)%tempChunkWidth == 0 && len(profile2)/tempChunkWidth == n

	samples := make([]ProfileSample, n)
	for i := 0; i < n; i++ {
		chunk := profile[i*depthChunkWidth : i*depthChunkWidth+depthChunkWidth]
		depthDm, err := strconv.Atoi(chunk[:4])
		if err != nil {
			return nil // one malformed sample means the whole decode is untrustworthy
		}
		samples[i] = ProfileSample{OffsetSeconds: i * intervalSeconds, DepthM: float64(depthDm) / 10}

		if hasTemp {
			tempChunk := profile2[i*tempChunkWidth : i*tempChunkWidth+tempChunkWidth]
			tempC, err := strconv.Atoi(tempChunk[:2])
			if err == nil && tempC > 0 {
				v := float64(tempC)
				samples[i].TemperatureC = &v
			}
		}
	}
	return samples
}

var dmsPattern = regexp.MustCompile(`^\s*(\d+(?:\.\d+)?)°\s*(?:(\d+(?:\.\d+)?)'\s*)?(?:(\d+(?:\.\d+)?)"\s*)?([NSEW])\s*$`)

// parseDegrees reads Diving Log's 55°45'12.3"N as well as a plain decimal; 0 or empty means no position.
func parseDegrees(s string) (float64, bool) {
	s = strings.TrimSpace(strings.ReplaceAll(s, ",", "."))
	if s == "" {
		return 0, false
	}
	if v, err := strconv.ParseFloat(s, 64); err == nil {
		return v, v != 0 && math.Abs(v) <= 180
	}
	m := dmsPattern.FindStringSubmatch(s)
	if m == nil {
		return 0, false
	}
	deg, _ := strconv.ParseFloat(m[1], 64)
	mins, _ := strconv.ParseFloat(m[2], 64)
	sec, _ := strconv.ParseFloat(m[3], 64)
	v := deg + mins/60 + sec/3600
	if m[4] == "S" || m[4] == "W" {
		v = -v
	}
	return v, v != 0 && math.Abs(v) <= 180
}
