package divelog

import (
	"reflect"
	"testing"
)

const decoUDDF = `<?xml version="1.0"?>
<uddf version="3.2.1">
 <gasdefinitions>
  <mix id="air"><o2>0.21</o2></mix>
  <mix id="ean32"><o2>0.32</o2><he>0.0</he></mix>
  <mix id="ean50"><o2>0.5</o2></mix>
 </gasdefinitions>
 <profiledata><repetitiongroup><dive>
  <informationbeforedive><datetime>2026-11-14T09:40:00+02:00</datetime></informationbeforedive>
  <samples>
   <waypoint><depth>1</depth><divetime>0</divetime><nodecotime>0</nodecotime><switchmix ref="ean32"/></waypoint>
   <waypoint><depth>30</depth><divetime>600</divetime><nodecotime>300</nodecotime><temperature>296.15</temperature></waypoint>
   <waypoint><depth>29</depth><divetime>1200</divetime><nodecotime>0</nodecotime><decostop kind="mandatory" decodepth="3" duration="60"/><decostop kind="mandatory" decodepth="6" duration="60"/></waypoint>
   <waypoint><depth>6</depth><divetime>1800</divetime><decostop kind="safety" decodepth="5" duration="180"/><switchmix ref="ean50"/></waypoint>
   <waypoint><depth>0</depth><divetime>2400</divetime></waypoint>
   <waypoint><depth>0</depth><divetime>2520</divetime></waypoint>
  </samples>
  <informationafterdive><greatestdepth>30.4</greatestdepth><diveduration>2400</diveduration></informationafterdive>
 </dive></repetitiongroup></profiledata>
</uddf>`

func TestParseUDDFDecoGasAndLocalTime(t *testing.T) {
	dives, err := ParseUDDF([]byte(decoUDDF))
	if err != nil {
		t.Fatal(err)
	}
	e := dives[0].ToEntry()

	if want := []Gas{{O2: 32}, {O2: 50}}; !reflect.DeepEqual(e.Gases, want) {
		t.Errorf("gases = %v, want %v", e.Gases, want)
	}
	if e.UTCOffsetMinutes == nil || *e.UTCOffsetMinutes != 120 {
		t.Errorf("offset = %v, want 120", e.UTCOffsetMinutes)
	}
	if n := len(e.ProfileSamples); n != 5 {
		t.Fatalf("samples = %d, want 5 without the surface tail", n)
	}
	s := e.ProfileSamples
	if s[0].NDLSeconds != nil {
		t.Error("a zero NDL in the first sample is not deco and should be dropped")
	}
	if s[1].NDLSeconds == nil || *s[1].NDLSeconds != 300 || s[1].StopDepthM != nil {
		t.Errorf("second sample = %+v, want 300 s of NDL and no stop", s[1])
	}
	if s[2].StopDepthM == nil || *s[2].StopDepthM != 6 || s[2].NDLSeconds != nil {
		t.Errorf("third sample = %+v, want the deeper 6 m stop and no NDL", s[2])
	}
	if s[3].StopDepthM != nil {
		t.Error("a safety stop must not count as deco")
	}
	if *e.MaxDepthM != 30.4 {
		t.Errorf("max depth = %v, want the computer's own 30.4", *e.MaxDepthM)
	}
}

func TestCleanSamplesKeepsDepthBeyondStatedDuration(t *testing.T) {
	duration := 10.0
	in := []ProfileSample{{OffsetSeconds: 0}, {OffsetSeconds: 10, DepthM: 12}, {OffsetSeconds: 20, DepthM: 9}, {OffsetSeconds: 30}}
	if got := cleanSamples(in, &duration); len(got) != 3 {
		t.Errorf("kept %d samples, want 3: a wrong duration must not cut real diving", len(got))
	}
}
