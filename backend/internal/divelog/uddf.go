package divelog

import (
	"encoding/xml"
	"errors"
	"math"
	"slices"
	"strings"
	"time"
)

var ErrInvalidUDDF = errors.New("could not parse UDDF file")

// uddfDocument mirrors just the subset of the UDDF schema this app cares about; every other element (equipment, gasdefinitions, buddies, etc.) is simply ignored by encoding/xml.
type uddfDocument struct {
	GasDefinitions struct {
		Mix []struct {
			ID string   `xml:"id,attr"`
			O2 *float64 `xml:"o2"` // fractions, 0.32 for EAN32
			He *float64 `xml:"he"`
		} `xml:"mix"`
	} `xml:"gasdefinitions"`
	DiveSite struct {
		Site []struct {
			ID        string `xml:"id,attr"`
			Name      string `xml:"name"`
			Geography struct {
				Address struct {
					Country string `xml:"country"`
				} `xml:"address"`
				Latitude  *float64 `xml:"latitude"`
				Longitude *float64 `xml:"longitude"`
			} `xml:"geography"`
		} `xml:"site"`
	} `xml:"divesite"`
	ProfileData struct {
		RepetitionGroup []struct {
			Dive []uddfDive `xml:"dive"`
		} `xml:"repetitiongroup"`
	} `xml:"profiledata"`
}

type uddfDive struct {
	InformationBefore struct {
		DateTime string `xml:"datetime"`
		Link     struct {
			Ref string `xml:"ref,attr"`
		} `xml:"link"`
	} `xml:"informationbeforedive"`
	Samples struct {
		Waypoint []struct {
			Depth       *float64 `xml:"depth"`
			DiveTime    *float64 `xml:"divetime"`
			Temperature *float64 `xml:"temperature"` // Kelvin, per the UDDF spec
			NoDecoTime  *float64 `xml:"nodecotime"`  // seconds
			DecoStop    []struct {
				Kind  string  `xml:"kind,attr"`
				Depth float64 `xml:"decodepth,attr"`
			} `xml:"decostop"`
			SwitchMix struct {
				Ref string `xml:"ref,attr"`
			} `xml:"switchmix"`
		} `xml:"waypoint"`
	} `xml:"samples"`
	TankData []struct {
		Link []struct {
			Ref string `xml:"ref,attr"`
		} `xml:"link"`
	} `xml:"tankdata"`
	InformationAfter struct {
		GreatestDepth     *float64 `xml:"greatestdepth"`
		AverageDepth      *float64 `xml:"averagedepth"`
		DiveDuration      *float64 `xml:"diveduration"`
		LowestTemperature *float64 `xml:"lowesttemperature"`
	} `xml:"informationafterdive"`
}

// ParsedDive is one dive extracted from a UDDF file, still in the file's own units; ToEntry converts it into the app's Entry shape (Celsius, minutes, one user).
type ParsedDive struct {
	DivedAt        time.Time
	MaxDepthM      *float64
	AvgDepthM      *float64
	DurationSecs   *float64
	MinTempKelvin  *float64
	SiteName       *string
	Country        *string
	Latitude       *float64
	Longitude      *float64
	ProfileSamples []ProfileSample
	Gases          []Gas
	UTCOffsetMins  int
}

// ParseUDDF extracts every <dive> across all repetition groups, reporting ErrInvalidUDDF (not an empty result) for a file with no recognizable dives.
func ParseUDDF(data []byte) ([]ParsedDive, error) {
	var doc uddfDocument
	if err := xml.Unmarshal(data, &doc); err != nil {
		return nil, ErrInvalidUDDF
	}

	siteNames := map[string]string{}
	siteLat := map[string]float64{}
	siteLon := map[string]float64{}
	siteCountries := map[string]string{}
	for _, site := range doc.DiveSite.Site {
		siteNames[site.ID] = site.Name
		siteCountries[site.ID] = strings.TrimSpace(site.Geography.Address.Country)
		if site.Geography.Latitude != nil {
			siteLat[site.ID] = *site.Geography.Latitude
		}
		if site.Geography.Longitude != nil {
			siteLon[site.ID] = *site.Geography.Longitude
		}
	}

	mixes := map[string]Gas{}
	for _, m := range doc.GasDefinitions.Mix {
		if m.O2 == nil || *m.O2 <= 0 || *m.O2 > 1 {
			continue
		}
		g := Gas{O2: int(math.Round(*m.O2 * 100))}
		if m.He != nil {
			g.He = int(math.Round(*m.He * 100))
		}
		mixes[m.ID] = g
	}

	var dives []ParsedDive
	for _, group := range doc.ProfileData.RepetitionGroup {
		for _, d := range group.Dive {
			parsed, ok := parseDive(d, siteNames, siteLat, siteLon)
			if ok {
				parsed.Gases = diveGases(d, mixes)
				if c := siteCountries[d.InformationBefore.Link.Ref]; c != "" {
					parsed.Country = &c
				}
				dives = append(dives, parsed)
			}
		}
	}
	if len(dives) == 0 {
		return nil, ErrInvalidUDDF
	}
	return dives, nil
}

// parseDive returns ok=false only for a <dive> with no usable start time; everything else is optional and left nil/empty when absent.
func parseDive(d uddfDive, siteNames map[string]string, siteLat, siteLon map[string]float64) (ParsedDive, bool) {
	divedAt, err := parseUDDFTime(d.InformationBefore.DateTime)
	if err != nil {
		return ParsedDive{}, false
	}

	var samples []ProfileSample
	var maxDepthFromSamples *float64
	var minTempFromSamples *float64
	for _, wp := range d.Samples.Waypoint {
		if wp.Depth == nil || wp.DiveTime == nil {
			continue
		}
		var tempC *float64
		if wp.Temperature != nil {
			c := kelvinToCelsius(*wp.Temperature)
			tempC = &c
			if minTempFromSamples == nil || c < *minTempFromSamples {
				minTempFromSamples = &c
			}
		}
		if maxDepthFromSamples == nil || *wp.Depth > *maxDepthFromSamples {
			maxDepthFromSamples = wp.Depth
		}
		var stop *float64
		for _, ds := range wp.DecoStop {
			// Safety stops are advice, not deco, so only mandatory ones count.
			if ds.Kind == "safety" || ds.Depth <= 0 || (stop != nil && ds.Depth <= *stop) {
				continue
			}
			depth := ds.Depth
			stop = &depth
		}
		var ndl *int
		if wp.NoDecoTime != nil && stop == nil {
			v := int(*wp.NoDecoTime)
			ndl = &v
		}
		samples = append(samples, ProfileSample{
			OffsetSeconds: int(*wp.DiveTime),
			DepthM:        *wp.Depth,
			TemperatureC:  tempC,
			NDLSeconds:    ndl,
			StopDepthM:    stop,
		})
	}
	samples = cleanSamples(samples, d.InformationAfter.DiveDuration)

	avgDepth := d.InformationAfter.AverageDepth
	if avgDepth == nil && len(samples) > 0 {
		var depthSum float64
		for _, s := range samples {
			depthSum += s.DepthM
		}
		avg := depthSum / float64(len(samples))
		avgDepth = &avg
	}

	maxDepth := d.InformationAfter.GreatestDepth
	if maxDepth == nil {
		maxDepth = maxDepthFromSamples
	}

	duration := d.InformationAfter.DiveDuration
	if duration == nil && len(samples) > 0 {
		last := float64(samples[len(samples)-1].OffsetSeconds)
		duration = &last
	}

	var minTempKelvin *float64
	if d.InformationAfter.LowestTemperature != nil {
		minTempKelvin = d.InformationAfter.LowestTemperature
	} else if minTempFromSamples != nil {
		k := celsiusToKelvin(*minTempFromSamples)
		minTempKelvin = &k
	}

	var siteName *string
	var lat, lon *float64
	if ref := d.InformationBefore.Link.Ref; ref != "" {
		if name, ok := siteNames[ref]; ok && name != "" {
			siteName = &name
		}
		if v, ok := siteLat[ref]; ok {
			lat = &v
		}
		if v, ok := siteLon[ref]; ok {
			lon = &v
		}
	}

	_, offsetSecs := divedAt.Zone()
	return ParsedDive{
		DivedAt:        divedAt,
		UTCOffsetMins:  offsetSecs / 60,
		MaxDepthM:      maxDepth,
		AvgDepthM:      avgDepth,
		DurationSecs:   duration,
		MinTempKelvin:  minTempKelvin,
		SiteName:       siteName,
		Latitude:       lat,
		Longitude:      lon,
		ProfileSamples: samples,
	}, true
}

// ToEntry converts a parsed dive (file units) into the app's storage shape (Celsius, minutes).
func (p ParsedDive) ToEntry() Entry {
	e := Entry{
		Source:         SourceImported,
		DivedAt:        p.DivedAt,
		MaxDepthM:      p.MaxDepthM,
		AvgDepthM:      p.AvgDepthM,
		SiteName:       p.SiteName,
		Country:        p.Country,
		Latitude:       p.Latitude,
		Longitude:      p.Longitude,
		ProfileSamples: p.ProfileSamples,
		Gases:          p.Gases,

		UTCOffsetMinutes: &p.UTCOffsetMins,
	}
	if p.DurationSecs != nil {
		minutes := int(*p.DurationSecs / 60)
		e.DurationMinutes = &minutes
	}
	if p.MinTempKelvin != nil {
		c := kelvinToCelsius(*p.MinTempKelvin)
		e.MinTemperatureC = &c
	}
	return e
}

// diveGases lists the mixes in order of use: switches during the dive first, otherwise whatever the tanks point at.
func diveGases(d uddfDive, mixes map[string]Gas) []Gas {
	var gases []Gas
	add := func(ref string) {
		if g, ok := mixes[ref]; ok && !slices.Contains(gases, g) {
			gases = append(gases, g)
		}
	}
	for _, wp := range d.Samples.Waypoint {
		add(wp.SwitchMix.Ref)
	}
	if len(gases) > 0 {
		return gases
	}
	for _, tank := range d.TankData {
		for _, link := range tank.Link {
			add(link.Ref)
		}
	}
	return gases
}

func kelvinToCelsius(k float64) float64 { return k - 273.15 }
func celsiusToKelvin(c float64) float64 { return c + 273.15 }

// parseUDDFTime accepts the two datetime shapes real-world exports produce, full RFC3339 and the bare "2006-01-02T15:04:05" (treated as UTC, same fallback Subsurface uses).
func parseUDDFTime(s string) (time.Time, error) {
	if s == "" {
		return time.Time{}, errors.New("empty datetime")
	}
	if t, err := time.Parse(time.RFC3339, s); err == nil {
		return t, nil
	}
	if t, err := time.Parse("2006-01-02T15:04:05", s); err == nil {
		return t.UTC(), nil
	}
	return time.Time{}, errors.New("unrecognized datetime format: " + s)
}
