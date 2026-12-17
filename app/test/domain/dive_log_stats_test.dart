import 'package:divebubble/domain/dive_log_stats.dart';
import 'package:divebubble/domain/entities/dive_log_entry.dart';
import 'package:flutter_test/flutter_test.dart';

DiveLogEntry dive({double? depth, int? minutes, String? country}) => DiveLogEntry(
  id: 'x',
  source: 'manual',
  divedAt: DateTime(2026, 11, 14),
  createdAt: DateTime(2026, 11, 14),
  maxDepthM: depth,
  durationMinutes: minutes,
  country: country,
);

void main() {
  test('sums time, takes the deepest dive and counts each country once', () {
    final s = DiveLogStats.from([
      dive(depth: 32.4, minutes: 52, country: 'Egypt'),
      dive(depth: 18, minutes: 44, country: ' egypt '),
      dive(depth: 41.1, country: 'Denmark'),
      dive(),
    ]);
    expect(s.totalMinutes, 96);
    expect(s.maxDepthM, 41.1);
    expect(s.countryCount, 2);
  });

  test('an empty log has nothing to show', () {
    final s = DiveLogStats.from([]);
    expect((s.totalMinutes, s.maxDepthM, s.countryCount), (0, null, 0));
  });
}
