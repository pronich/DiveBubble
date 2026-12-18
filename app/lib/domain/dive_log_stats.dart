import 'entities/dive_log_entry.dart';

/// Totals for the Dive Log home; null or zero means "nothing recorded", which the UI hides instead of showing a dash.
class DiveLogStats {
  const DiveLogStats({required this.totalMinutes, required this.maxDepthM, required this.countryCount});

  factory DiveLogStats.from(Iterable<DiveLogEntry> entries) {
    var minutes = 0;
    double? deepest;
    final countries = <String>{};
    for (final e in entries) {
      minutes += e.durationMinutes ?? 0;
      final depth = e.maxDepthM;
      if (depth != null && (deepest == null || depth > deepest)) deepest = depth;
      final country = e.country?.trim().toLowerCase() ?? '';
      if (country.isNotEmpty) countries.add(country);
    }
    return DiveLogStats(totalMinutes: minutes, maxDepthM: deepest, countryCount: countries.length);
  }

  final int totalMinutes;
  final double? maxDepthM;
  final int countryCount;
}
