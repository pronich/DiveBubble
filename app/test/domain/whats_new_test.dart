import 'package:divebubble/domain/entities/dive_log_entry.dart';
import 'package:divebubble/domain/whats_new.dart';
import 'package:flutter_test/flutter_test.dart';

DiveLogEntry dive({String? computerDiveId, int? chartVersion, bool chart = true}) => DiveLogEntry(
  id: 'x',
  source: chart ? 'imported' : 'manual',
  divedAt: DateTime.utc(2026, 11, 14, 7, 40),
  createdAt: DateTime.utc(2026, 11, 14),
  computerDiveId: computerDiveId,
  chartVersion: chartVersion,
  profileSamples: chart ? const [DiveProfileSample(offsetSeconds: 0, depthM: 1)] : const [],
);

void main() {
  test('nothing to show to a new diver, or one whose charts are all current', () {
    expect(whatsNewFor(const []), isNull);
    expect(whatsNewFor([dive(chart: false), dive(computerDiveId: 'shearwater:1:a', chartVersion: currentChartVersion)]), isNull);
  });

  test('asks only for the steps the diver needs', () {
    expect(whatsNewFor([dive(computerDiveId: 'shearwater:1:a')]), (loadAgain: true, importAgain: false));
    expect(whatsNewFor([dive()]), (loadAgain: false, importAgain: true));
    expect(whatsNewFor([dive(computerDiveId: 'shearwater:1:a'), dive(computerDiveId: 'garmin:7')]), (loadAgain: true, importAgain: true));
  });
}
