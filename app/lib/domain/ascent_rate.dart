import 'entities/dive_log_entry.dart';

/// Faster than this on the way up is too fast: the usual 10 m/min that computers warn at.
const fastAscentMetersPerMinute = 10;

/// Averaged over 30 s because neighbouring samples jump too much to read.
const _windowSeconds = 30;

/// Metres per minute leading up to [index], positive on the way up; null until the window is filled.
double? ascentRate(List<DiveProfileSample> samples, int index) {
  final now = samples[index];
  for (var i = index - 1; i >= 0; i--) {
    final seconds = now.offsetSeconds - samples[i].offsetSeconds;
    if (seconds >= _windowSeconds) return (samples[i].depthM - now.depthM) * 60 / seconds;
  }
  return null;
}
