package divelog

import (
	"archive/zip"
	"bytes"
	"testing"
	"time"

	"github.com/muktihari/fit/encoder"
	"github.com/muktihari/fit/profile/filedef"
	"github.com/muktihari/fit/profile/mesgdef"
	"github.com/muktihari/fit/profile/typedef"
	"github.com/muktihari/fit/profile/untyped/mesgnum"
)

// garminDive writes a 40-minute dive to 30 m the way a Descent would: records every 10 s, a session, its summary and gases.
func garminDive(t *testing.T) []byte {
	t.Helper()
	start := time.Date(2026, 11, 14, 7, 40, 0, 0, time.UTC)
	f := filedef.NewActivity()
	f.FileId.SetManufacturer(typedef.ManufacturerGarmin).SetTimeCreated(start)
	for s := 0; s <= 2400; s += 10 {
		depth := 30.0
		switch {
		case s < 300:
			depth = float64(s) / 10
		case s > 1800:
			depth = 30 - float64(s-1800)/20
		}
		r := mesgdef.NewRecord(nil).SetTimestamp(start.Add(time.Duration(s) * time.Second)).
			SetDepth(uint32(depth * 1000)).SetTemperature(int8(24 - depth/10)).
			SetCnsLoad(uint8(s / 240)).SetN2Load(uint16(s / 30)).SetPo2(uint8(32 * (1 + depth/10)))
		switch {
		case s >= 1500 && s < 2000:
			r.SetNdlTime(0).SetNextStopDepth(6000)
		default:
			r.SetNdlTime(uint32(3000 - s)).SetNextStopDepth(0)
		}
		f.Records = append(f.Records, r)
	}
	// The surface tail some watches keep recording after the dive.
	f.Records = append(f.Records, mesgdef.NewRecord(nil).SetTimestamp(start.Add(2410*time.Second)).SetDepth(0))
	f.Sessions = append(f.Sessions, mesgdef.NewSession(nil).SetSport(typedef.SportDiving).SetStartTime(start).
		SetTimestamp(start.Add(2400*time.Second)).SetTotalElapsedTime(2400*1000).
		SetStartPositionLat(319_000_000).SetStartPositionLong(404_000_000))
	f.Activity = mesgdef.NewActivity(nil).SetTimestamp(start.Add(2400 * time.Second)).
		SetLocalTimestamp(start.Add(2400*time.Second + 2*time.Hour))
	f.UnrelatedMessages = append(f.UnrelatedMessages,
		mesgdef.NewDiveSummary(nil).SetReferenceMesg(typedef.MesgNum(mesgnum.Session)).SetReferenceIndex(0).
			SetMaxDepth(30_400).SetAvgDepth(21_000).ToMesg(nil),
		mesgdef.NewDiveGas(nil).SetMessageIndex(0).SetOxygenContent(32).SetHeliumContent(0).SetStatus(typedef.DiveGasStatusEnabled).ToMesg(nil),
		mesgdef.NewDiveGas(nil).SetMessageIndex(1).SetOxygenContent(50).SetStatus(typedef.DiveGasStatusDisabled).ToMesg(nil),
	)
	fit := f.ToFIT(nil)
	var buf bytes.Buffer
	if err := encoder.New(&buf).Encode(&fit); err != nil {
		t.Fatal(err)
	}
	return buf.Bytes()
}

func TestParseFIT(t *testing.T) {
	data := garminDive(t)
	if !looksLikeFIT(data) {
		t.Fatal("not recognized as FIT")
	}
	entries, err := parseImportFile(data)
	if err != nil {
		t.Fatal(err)
	}
	if len(entries) != 1 {
		t.Fatalf("got %d dives", len(entries))
	}
	e := entries[0]
	if !e.DivedAt.Equal(time.Date(2026, 11, 14, 7, 40, 0, 0, time.UTC)) || *e.DurationMinutes != 40 {
		t.Errorf("time: %v, %d min", e.DivedAt, *e.DurationMinutes)
	}
	if *e.MaxDepthM != 30.4 || *e.AvgDepthM != 21 {
		t.Errorf("depth from the summary: max %v avg %v", *e.MaxDepthM, *e.AvgDepthM)
	}
	if e.UTCOffsetMinutes == nil || *e.UTCOffsetMinutes != 120 {
		t.Errorf("offset %v", e.UTCOffsetMinutes)
	}
	if len(e.Gases) != 1 || e.Gases[0].O2 != 32 {
		t.Errorf("only switched-on gases: %v", e.Gases)
	}
	if e.Latitude == nil || *e.Latitude < 26 || *e.Latitude > 27 {
		t.Errorf("latitude %v", e.Latitude)
	}
	if *e.MinTemperatureC != 21 {
		t.Errorf("min temperature %v", *e.MinTemperatureC)
	}
	last := e.ProfileSamples[len(e.ProfileSamples)-1]
	if last.OffsetSeconds != 2400 {
		t.Errorf("surface tail kept: last sample at %d s", last.OffsetSeconds)
	}
	deco, ndl := e.ProfileSamples[160], e.ProfileSamples[100]
	if deco.StopDepthM == nil || *deco.StopDepthM != 6 || deco.NDLSeconds != nil {
		t.Errorf("deco sample: %+v", deco)
	}
	if ndl.NDLSeconds == nil || *ndl.NDLSeconds != 2000 || ndl.StopDepthM != nil {
		t.Errorf("ndl sample: %+v", ndl)
	}
	if ndl.CNSPercent == nil || *ndl.CNSPercent != 4 || ndl.N2LoadPercent == nil || *ndl.N2LoadPercent != 33 ||
		ndl.PPO2 == nil || *ndl.PPO2 != 1.28 || ndl.GF99 != nil {
		t.Errorf("computer values at 1000 s: %+v", ndl)
	}
}

func TestParseFITInsideZip(t *testing.T) {
	var buf bytes.Buffer
	z := zip.NewWriter(&buf)
	w, _ := z.Create("21234567890_ACTIVITY.fit")
	w.Write(garminDive(t))
	z.Close()
	entries, err := parseImportFile(buf.Bytes())
	if err != nil || len(entries) != 1 {
		t.Fatalf("Garmin Connect export: %v, %d dives", err, len(entries))
	}
}

func TestParseFITWithoutDives(t *testing.T) {
	f := filedef.NewActivity()
	f.Sessions = append(f.Sessions, mesgdef.NewSession(nil).SetSport(typedef.SportRunning).SetStartTime(time.Now()))
	fit := f.ToFIT(nil)
	var buf bytes.Buffer
	if err := encoder.New(&buf).Encode(&fit); err != nil {
		t.Fatal(err)
	}
	if _, err := parseImportFile(buf.Bytes()); err != ErrNoDivesInFIT {
		t.Fatalf("a run is not a dive: %v", err)
	}
}
