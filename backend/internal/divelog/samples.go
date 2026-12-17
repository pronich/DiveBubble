package divelog

// surfaceDepthM is how shallow a sample must be to count as "back at the surface".
const surfaceDepthM = 2.0

// cleanSamples drops the surface tail many computers keep recording after the dive, plus the false "0 min left" some write at the very start.
func cleanSamples(samples []ProfileSample, durationSecs *float64) []ProfileSample {
	if len(samples) == 0 {
		return samples
	}
	if first := &samples[0]; first.NDLSeconds != nil && *first.NDLSeconds == 0 && first.StopDepthM == nil {
		first.NDLSeconds = nil
	}
	if durationSecs == nil || *durationSecs <= 0 {
		return samples
	}
	end := len(samples)
	for end > 1 && float64(samples[end-1].OffsetSeconds) > *durationSecs && samples[end-1].DepthM < surfaceDepthM {
		end--
	}
	return samples[:end]
}
