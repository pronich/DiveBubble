package divelog

import (
	"bytes"
	"compress/gzip"
	"database/sql"
	"encoding/binary"
	"encoding/json"
	"math"
	"os"
	"path/filepath"
	"reflect"
	"testing"
	"time"
)

// All data here is made up; this repository is public.

func TestParseUDDFCountry(t *testing.T) {
	const doc = `<uddf><divesite><site id="s1"><name>Reef</name><geography><address><country>Egypt</country></address></geography></site></divesite>
<profiledata><repetitiongroup><dive><informationbeforedive><datetime>2026-05-01T10:00:00</datetime><link ref="s1"/></informationbeforedive>
<informationafterdive><greatestdepth>12</greatestdepth><diveduration>1800</diveduration></informationafterdive></dive></repetitiongroup></profiledata></uddf>`
	dives, err := ParseUDDF([]byte(doc))
	if err != nil {
		t.Fatal(err)
	}
	if e := dives[0].ToEntry(); e.Country == nil || *e.Country != "Egypt" {
		t.Errorf("country = %v, want Egypt", e.Country)
	}
}

func TestParseCSVFromDiveLogApp(t *testing.T) {
	const file = "\ufeffDive Number,Dive Date Entry Time,Dive Site,Country/Region,Dive Time (mins),Max Depth (m),Water Temp (°C),#1 Percent O₂,#1 Percent He\n" +
		`1,"2026-05-01 10:15:00","Blue Hole","Egypt",42,"28,6","24,5","32","0"` + "\n"
	entries, err := ParseCSV([]byte(file))
	if err != nil {
		t.Fatal(err)
	}
	e := entries[0]
	if !e.DivedAt.Equal(time.Date(2026, 5, 1, 10, 15, 0, 0, time.UTC)) {
		t.Errorf("start = %v", e.DivedAt)
	}
	if *e.SiteName != "Blue Hole" || *e.Country != "Egypt" || *e.DurationMinutes != 42 {
		t.Errorf("site, country, time = %v %v %v", *e.SiteName, *e.Country, *e.DurationMinutes)
	}
	if *e.MaxDepthM != 28.6 || *e.MinTemperatureC != 24.5 {
		t.Errorf("depth, temperature = %v %v, want the decimal commas read", *e.MaxDepthM, *e.MinTemperatureC)
	}
	if !reflect.DeepEqual(e.Gases, []Gas{{O2: 32}}) {
		t.Errorf("gases = %v", e.Gases)
	}
}

func TestParseDegrees(t *testing.T) {
	for in, want := range map[string]float64{`27°15'0.0"N`: 27.25, `33°49'48"E`: 33.83, `100°30'0.0"W`: -100.5, "-12.5": -12.5} {
		if got, ok := parseDegrees(in); !ok || math.Abs(got-want) > 1e-6 {
			t.Errorf("parseDegrees(%q) = %v %v, want %v", in, got, ok, want)
		}
	}
	for _, in := range []string{"", "0", "nowhere"} {
		if _, ok := parseDegrees(in); ok {
			t.Errorf("parseDegrees(%q) should be no position", in)
		}
	}
}

// packShearwater stores a log the way Shearwater Cloud does: 4-byte length, gzip, then padding.
func packShearwater(t *testing.T, raw []byte) []byte {
	var buf bytes.Buffer
	_ = binary.Write(&buf, binary.LittleEndian, uint32(len(raw)))
	zw := gzip.NewWriter(&buf)
	if _, err := zw.Write(raw); err != nil {
		t.Fatal(err)
	}
	if err := zw.Close(); err != nil {
		t.Fatal(err)
	}
	buf.Write(make([]byte, 16))
	return buf.Bytes()
}

// pnfDive is a metric dive in the computer's own records: 10 s samples down to 20 m and back.
func pnfDive() []byte {
	record := func(kind byte) []byte { r := make([]byte, pnfRecordSize); r[0] = kind; return r }
	var out []byte
	out = append(out, record(pnfOpening0)...) // units byte left at 0: metric
	opening4 := record(pnfOpening4)
	opening4[16] = 8 // an older log version, so the default 10 s interval applies
	out = append(out, opening4...)
	for i, dm := range []int{50, 200, 200, 100, 30} {
		s := record(pnfDiveSample)
		s[1+22] = byte(i) // CNS %
		s[1+24] = 0xFF    // no GF99 while loading
		if i == 4 {
			s[1+24] = 40
		}
		binary.BigEndian.PutUint16(s[1:], uint16(dm))
		s[1+7] = 32 // O2
		s[1+9] = 15 // minutes of NDL
		s[1+13] = 24
		out = append(out, s...)
	}
	return out
}

func TestParseShearwaterCloud(t *testing.T) {
	path := filepath.Join(t.TempDir(), "cloud.db")
	db, err := sql.Open("sqlite", path)
	if err != nil {
		t.Fatal(err)
	}
	for _, q := range []string{
		`CREATE TABLE dive_details (DiveId varchar, DiveDate datetime, Depth varchar, DiveLengthTime varchar, Location varchar, Site varchar, Buddy varchar, Notes varchar)`,
		`CREATE TABLE log_data (log_id varchar, format varchar, data_bytes_1 BLOB, data_bytes_2 BLOB, calculated_values_from_samples varchar)`,
	} {
		if _, err := db.Exec(q); err != nil {
			t.Fatal(err)
		}
	}
	insert := func(id, date, depth, length, location, site, format string, b1, b2 []byte) {
		if _, err := db.Exec(`INSERT INTO dive_details VALUES (?, ?, ?, ?, ?, ?, 'Mark', '')`, id, date, depth, length, location, site); err != nil {
			t.Fatal(err)
		}
		if _, err := db.Exec(`INSERT INTO log_data VALUES (?, ?, ?, ?, '{"AverageDepth":11.5,"MinTemp":24.0}')`, id, format, b1, b2); err != nil {
			t.Fatal(err)
		}
	}
	insert("1", "2026-05-01 10:00:00", "20.3", "50", "Egypt - Red Sea", "Blue Hole", "sw-pnf", packShearwater(t, pnfDive()), nil)

	header, _ := json.Marshal(map[string]any{"imperialUnits": false, "sampleRateMs": 10000})
	// A record at time 0 sits between samples, as Shearwater Cloud writes them.
	records, _ := json.Marshal([]map[string]any{
		{"currentTime": 0, "currentDepth": 0.0},
		{"currentTime": 10000, "currentDepth": 4.0, "waterTemp": 20, "currentNdl": 99, "fractionO2": 0.21},
		{"currentTime": 0, "currentDepth": 0.0},
		{"currentTime": 30000, "currentDepth": 9.0, "waterTemp": 19, "currentNdl": 50, "fractionO2": 0.21, "CNSPercent": 2, "gf99": 12},
	})
	insert("2", "2021-09-03 12:00:00", "9.1", "20", "", "", "sw-clouddb", packShearwater(t, header), packShearwater(t, records))
	db.Close()

	data, err := os.ReadFile(path)
	if err != nil {
		t.Fatal(err)
	}
	entries, err := parseImportFile(data)
	if err != nil {
		t.Fatal(err)
	}
	if len(entries) != 2 {
		t.Fatalf("entries = %d, want 2", len(entries))
	}

	pnf := entries[0]
	if !pnf.DivedAt.Equal(time.Date(2026, 5, 1, 10, 0, 0, 0, time.UTC)) || *pnf.DurationMinutes != 1 {
		t.Errorf("start, minutes = %v %v", pnf.DivedAt, *pnf.DurationMinutes)
	}
	if *pnf.Country != "Egypt" || *pnf.SiteName != "Blue Hole" || pnf.Buddies[0].Name != "Mark" {
		t.Errorf("country, site, buddy = %v %v %v", *pnf.Country, *pnf.SiteName, pnf.Buddies)
	}
	if *pnf.MaxDepthM != 20.3 {
		t.Errorf("max depth = %v, want the summary's finer 20.3", *pnf.MaxDepthM)
	}
	if n := len(pnf.ProfileSamples); n != 5 {
		t.Fatalf("samples = %d, want 5", n)
	}
	s := pnf.ProfileSamples[1]
	if s.OffsetSeconds != 20 || s.DepthM != 20 || *s.TemperatureC != 24 || *s.NDLSeconds != 900 {
		t.Errorf("second sample = %+v", s)
	}
	if *s.CNSPercent != 1 || s.GF99 != nil || *pnf.ProfileSamples[4].GF99 != 40 {
		t.Errorf("CNS, GF99 = %v %v, last GF99 %v", *s.CNSPercent, s.GF99, pnf.ProfileSamples[4].GF99)
	}
	if !reflect.DeepEqual(pnf.Gases, []Gas{{O2: 32}}) {
		t.Errorf("gases = %v", pnf.Gases)
	}

	cloud := entries[1]
	if n := len(cloud.ProfileSamples); n != 2 {
		t.Fatalf("cloud samples = %d, want the 2 real ones", n)
	}
	if got := cloud.ProfileSamples[1].OffsetSeconds; got != 20 {
		t.Errorf("second cloud sample at %d s, want 20: time counts samples, not records", got)
	}
	if c := cloud.ProfileSamples[1]; *c.CNSPercent != 2 || *c.GF99 != 12 || cloud.ProfileSamples[0].GF99 != nil {
		t.Errorf("cloud CNS, GF99 = %+v", c)
	}
	if *cloud.MinTemperatureC != 19 || !reflect.DeepEqual(cloud.Gases, []Gas{{O2: 21}}) {
		t.Errorf("temperature, gases = %v %v", *cloud.MinTemperatureC, cloud.Gases)
	}
}

func TestWallClock(t *testing.T) {
	offset := 120
	e := Entry{DivedAt: time.Date(2026, 5, 1, 8, 0, 0, 0, time.UTC), UTCOffsetMinutes: &offset}
	if got := wallClock(e); !got.Equal(time.Date(2026, 5, 1, 10, 0, 0, 0, time.UTC)) {
		t.Errorf("wall clock = %v, want 10:00", got)
	}
}

func TestSameDive(t *testing.T) {
	at := func(h, m int) time.Time { return time.Date(2026, 8, 23, h, m, 0, 0, time.UTC) }
	dive := func(start time.Time, depth float64, minutes int) DiveShape {
		return DiveShape{Start: start, MaxDepthM: &depth, DurationMinutes: &minutes}
	}
	oceanic := dive(at(12, 6), 30.5, 62)
	for name, c := range map[string]struct {
		other DiveShape
		same  bool
	}{
		"another computer 11 min off":      {dive(at(12, 17), 30.6, 62), true},
		"same clock, a minute apart":       {dive(at(12, 7), 18, 40), true},
		"next dive after a surface break":  {dive(at(13, 30), 30, 60), false},
		"starts close, much shorter":       {dive(at(12, 15), 30, 35), false},
		"starts close, much shallower":     {dive(at(12, 15), 12, 62), false},
		"another computer 15 min off":      {dive(at(12, 21), 30.6, 60), true},
		"another computer beyond 20 min":   {dive(at(12, 27), 30.5, 62), false},
		"no length to compare, 10 min off": {DiveShape{Start: at(12, 16)}, false},
	} {
		if got := SameDive(oceanic, c.other); got != c.same {
			t.Errorf("%s: SameDive = %v, want %v", name, got, c.same)
		}
	}
	if SameDive(dive(at(12, 0), 6, 10), dive(at(12, 12), 6, 10)) {
		t.Error("two 10 min dives 12 min apart don't overlap, so they are two dives")
	}
}

// divingLogFile builds a made-up Diving Log 6 export; [full] adds gas columns and a Place table with coordinates.
func divingLogFile(t *testing.T, full bool) []byte {
	path := filepath.Join(t.TempDir(), "divinglog.sql")
	db, err := sql.Open("sqlite", path)
	if err != nil {
		t.Fatal(err)
	}
	extra := ""
	if full {
		extra = ", O2 REAL, He REAL, PlaceID INTEGER"
	}
	queries := []string{`CREATE TABLE Logbook (Divedate TEXT, Entrytime TEXT, Country TEXT, Place TEXT, Divetime REAL, Depth REAL,
		DepthAvg REAL, Watertemp REAL, Profile TEXT, Profile2 TEXT, ProfileInt INTEGER` + extra + `)`}
	if full {
		queries = append(queries,
			`CREATE TABLE Place (ID INTEGER, Lat TEXT, Lon TEXT)`,
			`INSERT INTO Place VALUES (1, '27°15''0.0"N', '33°49''48"E')`,
			`INSERT INTO Logbook VALUES ('2026-05-01', '10:15', 'Egypt', 'Blue Hole', 42, 28.6, 14, 24, NULL, NULL, NULL, 32, 0, 1)`)
	} else {
		queries = append(queries, `INSERT INTO Logbook VALUES ('2026-05-01', '10:15', 'Egypt', 'Blue Hole', 42, 28.6, 14, 24, NULL, NULL, NULL)`)
	}
	for _, q := range queries {
		if _, err := db.Exec(q); err != nil {
			t.Fatal(err)
		}
	}
	db.Close()
	data, err := os.ReadFile(path)
	if err != nil {
		t.Fatal(err)
	}
	return data
}

func TestParseDivingLogSQLite(t *testing.T) {
	for _, full := range []bool{true, false} {
		entries, err := parseImportFile(divingLogFile(t, full))
		if err != nil {
			t.Fatalf("full=%v: %v", full, err)
		}
		e := entries[0]
		if !e.DivedAt.Equal(time.Date(2026, 5, 1, 10, 15, 0, 0, time.UTC)) || *e.SiteName != "Blue Hole" || *e.MaxDepthM != 28.6 {
			t.Errorf("full=%v: start, site, depth = %v %v %v", full, e.DivedAt, *e.SiteName, *e.MaxDepthM)
		}
		hasExtras := len(e.Gases) == 1 && e.Latitude != nil
		if hasExtras != full {
			t.Errorf("full=%v: gases %v, latitude %v", full, e.Gases, e.Latitude)
		}
	}
}
