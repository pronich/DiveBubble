import 'package:divebubble/domain/ascent_rate.dart';
import 'package:divebubble/domain/entities/dive_log_entry.dart';
import 'package:flutter_test/flutter_test.dart';

DiveLogEntry entry({int? offset, List<DiveProfileSample> samples = const []}) => DiveLogEntry(
  id: 'x',
  source: 'imported',
  divedAt: DateTime.utc(2026, 11, 14, 7, 40),
  createdAt: DateTime.utc(2026, 11, 14),
  utcOffsetMinutes: offset,
  profileSamples: samples,
);

void main() {
  test('a dive keeps the clock of its dive site, and editing it gives the same moment back', () {
    final e = entry(offset: 120);
    expect((e.localTime.hour, e.localTime.minute), (9, 40));
    expect(e.instantFor(e.localTime).isAtSameMomentAs(e.divedAt), isTrue);
    expect(entry().localTime.isAtSameMomentAs(e.divedAt), isTrue);
  });

  test('deco: stops deepest first, and no data is not the same as no deco', () {
    DiveProfileSample s(int t, {int? ndl, double? stop}) =>
        DiveProfileSample(offsetSeconds: t, depthM: 20, ndlSeconds: ndl, stopDepthM: stop);
    final deco = entry(samples: [s(0, ndl: 60), s(10, stop: 3), s(20, stop: 6), s(30, stop: 3)]);
    expect(deco.decoStops, [6, 3]);
    final clean = entry(samples: [s(0, ndl: 60)]);
    expect(clean.hasDecoData, isTrue);
    expect(clean.decoStops, isEmpty);
    expect(entry(samples: [s(0)]).hasDecoData, isFalse);
  });

  test('ascent speed is averaged over 30 seconds, up is positive', () {
    final samples = [
      for (final (i, d) in [20.0, 19.0, 19.5, 17.0].indexed) DiveProfileSample(offsetSeconds: i * 10, depthM: d),
    ];
    expect(ascentRate(samples, 3), closeTo(6, 1e-9));
    expect(ascentRate(samples, 2), isNull);
  });
}
