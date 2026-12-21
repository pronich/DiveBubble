import 'dart:math' as math;

import '../../../../domain/entities/dive_log_entry.dart';

/// Lines that can go over the depth; partial pressures are one button with two or three lines.
enum ChartLine { temperature, ndl, gf99, pressures, cns }

/// One line's value at every sample; null where the computer gave none.
class ChartSeries {
  const ChartSeries(this.line, this.values, {this.gas = PressureGas.o2});

  final ChartLine line;
  final List<double?> values;

  /// Which partial pressure, for [ChartLine.pressures].
  final PressureGas gas;
}

enum PressureGas { o2, n2, he }

/// Everything both charts draw, worked out once per dive.
class DiveChartData {
  DiveChartData._(this.samples, this.depthScale, this.series, this.ranges);

  factory DiveChartData(List<DiveProfileSample> samples, {double? maxDepthM, List<DiveGas> gases = const []}) {
    final deepest = samples.fold(maxDepthM ?? 0.0, (d, s) => math.max(d, s.depthM));
    // Next multiple of 5 that leaves a little water under the deepest point.
    final depthScale = math.max(5, ((deepest + 0.5) / 5).ceil() * 5).toDouble();

    List<double?> of(double? Function(DiveProfileSample) value) => [for (final s in samples) value(s)];
    final series = <ChartLine, List<ChartSeries>>{};
    void add(ChartLine line, List<double?> values, [PressureGas gas = PressureGas.o2]) {
      if (values.any((v) => v != null)) (series[line] ??= []).add(ChartSeries(line, values, gas: gas));
    }

    add(ChartLine.temperature, of((s) => s.temperatureC));
    // In deco there is no time left; NDL past 99 min only flattens everything else.
    add(
      ChartLine.ndl,
      of(
        (s) => s.inDeco
            ? 0
            : s.ndlSeconds == null
            ? null
            : math.min(99, s.ndlSeconds! / 60),
      ),
    );
    add(ChartLine.gf99, of((s) => s.gf99?.toDouble()));
    // Worked out from the gas only when the dive had one, since a switch time isn't stored.
    final gas = gases.length == 1 ? gases.single : null;
    final o2 = gas == null ? null : (gas.o2 == 0 ? 21 : gas.o2) / 100;
    final he = (gas?.he ?? 0) / 100;
    double ambient(DiveProfileSample s) => s.depthM / 10 + 1;
    add(ChartLine.pressures, of((s) => s.ppo2 ?? (o2 == null ? null : o2 * ambient(s))));
    if (o2 != null) {
      add(ChartLine.pressures, of((s) => (1 - o2 - he) * ambient(s)), PressureGas.n2);
      if (he > 0) add(ChartLine.pressures, of((s) => he * ambient(s)), PressureGas.he);
    }
    add(ChartLine.cns, of((s) => s.cnsPercent?.toDouble()));

    final ranges = <ChartLine, (double, double)>{};
    for (final MapEntry(key: line, value: lines) in series.entries) {
      final values = [for (final l in lines) ...l.values.nonNulls];
      final low = values.reduce(math.min), high = values.reduce(math.max);
      ranges[line] = switch (line) {
        ChartLine.temperature => (low.floorToDouble() - 1, high.ceilToDouble() + 1),
        ChartLine.ndl => (0, math.max(10, (high / 10).ceil() * 10).toDouble()),
        ChartLine.gf99 => (0, math.max(100, (high / 10).ceil() * 10).toDouble()),
        ChartLine.pressures => (0, math.max(2, high.ceil()).toDouble()),
        ChartLine.cns => (0, math.max(10, (high / 5).ceil() * 5).toDouble()),
      };
    }
    return DiveChartData._(samples, depthScale, series, ranges);
  }

  final List<DiveProfileSample> samples;

  /// Depth at the bottom of the chart, in metres.
  final double depthScale;
  final Map<ChartLine, List<ChartSeries>> series;

  /// Each line's own scale for the right axis.
  final Map<ChartLine, (double, double)> ranges;

  int get seconds => samples.last.offsetSeconds;

  /// The lines this dive has data for, in button order.
  List<ChartLine> get lines => [
    for (final l in ChartLine.values)
      if (series.containsKey(l)) l,
  ];

  bool get hasDeco => samples.any((s) => s.inDeco);

  /// The sample closest to [seconds] into the dive.
  int nearest(double seconds) {
    var best = 0;
    for (var i = 1; i < samples.length; i++) {
      if ((samples[i].offsetSeconds - seconds).abs() < (samples[best].offsetSeconds - seconds).abs()) best = i;
    }
    return best;
  }
}
