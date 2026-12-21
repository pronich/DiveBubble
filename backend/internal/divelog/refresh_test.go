package divelog

import "testing"

func TestRefreshOnlySameRecordingWithMoreValues(t *testing.T) {
	cns := 3
	old := []ProfileSample{{OffsetSeconds: 10, DepthM: 5}, {OffsetSeconds: 20, DepthM: 12.3}}
	fuller := []ProfileSample{{OffsetSeconds: 10, DepthM: 5}, {OffsetSeconds: 20, DepthM: 12.3, CNSPercent: &cns}}
	other := []ProfileSample{{OffsetSeconds: 10, DepthM: 5}, {OffsetSeconds: 20, DepthM: 13.1, CNSPercent: &cns}}

	if !sameRecording(old, fuller) || computerValues(fuller) <= computerValues(old) {
		t.Error("a fuller read of the same chart should replace it")
	}
	if sameRecording(old, other) {
		t.Error("a second computer's chart is not the same recording")
	}
	if sameRecording(old, fuller[:1]) {
		t.Error("different lengths are different recordings")
	}
}
