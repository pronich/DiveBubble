package divelog

import (
	"encoding/csv"
	"errors"
	"math"
	"strconv"
	"strings"
	"time"
)

var ErrInvalidCSV = errors.New("could not parse CSV file — check the column headers")

// csvAliases maps other apps' column names onto DiveBubble's template; so far the DiveLog app by MoreMobile.
var csvAliases = map[string]string{
	"dive date entry time": "date",
	"dive site":            "site",
	"country/region":       "country",
	"dive time (mins)":     "duration_min",
	"max depth (m)":        "max_depth_m",
	"average depth (m)":    "avg_depth_m",
	"water temp (°c)":      "min_temp_c",
	"comments":             "notes",
	"#1 percent o₂":        "o2_percent",
	"#1 percent he":        "he_percent",
}

// ParseCSV expects DiveBubble's own documented column template (date required, everything else optional and left nil if absent), matched case-insensitively in any order; csvAliases adds other apps' exports.
func ParseCSV(data []byte) ([]Entry, error) {
	reader := csv.NewReader(strings.NewReader(string(data)))
	reader.FieldsPerRecord = -1 // rows may have trailing columns omitted

	header, err := reader.Read()
	if err != nil {
		return nil, ErrInvalidCSV
	}
	col := make(map[string]int, len(header))
	for i, name := range header {
		key := strings.ToLower(strings.TrimSpace(strings.TrimPrefix(name, "\ufeff")))
		if alias, ok := csvAliases[key]; ok {
			key = alias
		}
		if _, taken := col[key]; !taken {
			col[key] = i
		}
	}
	dateIdx, ok := col["date"]
	if !ok {
		return nil, ErrInvalidCSV
	}

	get := func(row []string, name string) string {
		i, ok := col[name]
		if !ok || i >= len(row) {
			return ""
		}
		return strings.TrimSpace(row[i])
	}

	var entries []Entry
	for {
		row, err := reader.Read()
		if err != nil {
			break // io.EOF (normal end) or a malformed row — either way, stop reading further rows
		}
		if dateIdx >= len(row) || strings.TrimSpace(row[dateIdx]) == "" {
			continue // blank/trailing row
		}

		divedAt, err := parseCSVDateTime(get(row, "date"), get(row, "time"))
		if err != nil {
			continue // unparseable date on this row — skip it rather than failing the whole import
		}

		e := Entry{
			DivedAt:         divedAt,
			MaxDepthM:       parseCSVFloat(get(row, "max_depth_m")),
			AvgDepthM:       parseCSVFloat(get(row, "avg_depth_m")),
			DurationMinutes: parseCSVInt(get(row, "duration_min")),
			MinTemperatureC: parseCSVFloat(get(row, "min_temp_c")),

			UTCOffsetMinutes: new(int), // the file has the dive site's own clock, no zone
		}
		if v := get(row, "country"); v != "" {
			e.Country = &v
		}
		if v := get(row, "site"); v != "" {
			e.SiteName = &v
		}
		if v := get(row, "notes"); v != "" {
			e.Notes = &v
		}
		if o2 := parseCSVFloat(get(row, "o2_percent")); o2 != nil && *o2 > 0 && *o2 <= 100 {
			g := Gas{O2: int(math.Round(*o2))}
			if he := parseCSVFloat(get(row, "he_percent")); he != nil {
				g.He = int(math.Round(*he))
			}
			e.Gases = []Gas{g}
		}
		entries = append(entries, e)
	}

	if len(entries) == 0 {
		return nil, ErrInvalidCSV
	}
	return entries, nil
}

// parseCSVDateTime accepts "YYYY-MM-DD" alone, with "HH:MM", or as one "YYYY-MM-DD HH:MM[:SS]" value, treated as UTC since a plain CSV carries no timezone info, same fallback the UDDF parser uses.
func parseCSVDateTime(date, timeStr string) (time.Time, error) {
	if t, err := time.Parse("2006-01-02 15:04:05", date); err == nil {
		return t, nil
	}
	if t, err := time.Parse("2006-01-02 15:04", date); err == nil {
		return t, nil
	}
	if timeStr == "" {
		timeStr = "00:00"
	}
	return time.Parse("2006-01-02 15:04", date+" "+timeStr)
}

func parseCSVFloat(s string) *float64 {
	if s == "" {
		return nil
	}
	// Exports from a phone set to a European language write 28,6.
	s = strings.Replace(s, ",", ".", 1)
	v, err := strconv.ParseFloat(s, 64)
	if err != nil {
		return nil
	}
	return &v
}

func parseCSVInt(s string) *int {
	if s == "" {
		return nil
	}
	v, err := strconv.Atoi(s)
	if err != nil {
		return nil
	}
	return &v
}
