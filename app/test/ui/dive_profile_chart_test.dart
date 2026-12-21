import 'package:divebubble/domain/entities/dive_log_entry.dart';
import 'package:divebubble/l10n/app_localizations.dart';
import 'package:divebubble/ui/features/profile/views/dive_chart_analyze_page.dart';
import 'package:divebubble/ui/features/profile/views/dive_chart_data.dart';
import 'package:divebubble/ui/features/profile/views/dive_profile_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget host(List<DiveProfileSample> samples, {List<DiveGas> gases = const []}) => MaterialApp(
  locale: const Locale('ru'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(
    body: ListView(
      children: [DiveProfileChart(samples: samples, gases: gases)],
    ),
  ),
);

final _decoDive = [
  for (var i = 0; i <= 60; i++)
    DiveProfileSample(
      offsetSeconds: i * 10,
      depthM: 20.5,
      temperatureC: 23,
      ndlSeconds: i < 20 ? 600 : null,
      stopDepthM: i < 20 ? null : 6,
      cnsPercent: i ~/ 10,
      gf99: i < 30 ? null : 40 + i,
    ),
];

Finder _plot() => find.byWidgetPredicate((w) => w is CustomPaint && w.painter is DiveChartPainter);

void main() {
  testWidgets('dragging reads time, depth, speed, temperature and NDL or deco', (tester) async {
    await tester.pumpWidget(host(_decoDive));
    await tester.pumpAndSettle();
    expect(find.text('Ведите по графику'), findsOneWidget);
    expect(find.text('Деко-стоп'), findsOneWidget);

    final gesture = await tester.startGesture(tester.getRect(_plot()).center);
    await gesture.moveBy(const Offset(40, 0));
    await tester.pump();
    expect(find.text('20,5 м'), findsOneWidget);
    for (final text in ['- 0', ' м/мин']) {
      expect(find.text(text), findsOneWidget);
    }
    expect(find.text('23°C'), findsOneWidget);
    expect(find.text('деко 6 м'), findsOneWidget);
    await gesture.up();
    await tester.pump();
    expect(find.text('Ведите по графику'), findsOneWidget);
  });

  testWidgets('Analyze shows a button per line the dive has, and any of them at once', (tester) async {
    await tester.pumpWidget(host(_decoDive, gases: const [DiveGas(o2: 32)]));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Анализ'));
    await tester.pumpAndSettle();
    expect(find.byType(DiveChartAnalyzePage), findsOneWidget);
    for (final chip in ['Температура', 'NDL', 'GF99', 'ppO2 · ppN2', 'CNS']) {
      expect(find.text(chip), findsOneWidget);
    }

    DiveChartPainter painter() => tester.widget<CustomPaint>(_plot()).painter! as DiveChartPainter;
    expect(painter().lines, [ChartLine.ndl, ChartLine.gf99]);
    await tester.tap(find.text('CNS'));
    await tester.tap(find.text('NDL'));
    await tester.pump();
    expect(painter().lines, [ChartLine.gf99, ChartLine.cns]);
    expect(painter().focus, ChartLine.cns);

    // Values change in their own cells: CNS stays put while depth, rate and GF99 change.
    final plot = tester.getRect(_plot());
    final gesture = await tester.startGesture(plot.centerLeft + const Offset(60, 0));
    await tester.pump();
    final before = tester.getTopLeft(find.textContaining('CNS '));
    await gesture.moveTo(plot.centerRight - const Offset(60, 0));
    await tester.pump();
    expect(tester.getTopLeft(find.textContaining('CNS ')), before);
    await gesture.up();
    // Lets the double-tap wait run out.
    await tester.pump(const Duration(seconds: 1));

    await tester.tap(find.byTooltip('Сетка'));
    await tester.pump();
    expect(painter().grid, isFalse);
  });

  testWidgets('a fast ascent is red', (tester) async {
    await tester.pumpWidget(
      host([for (var i = 0; i <= 20; i++) DiveProfileSample(offsetSeconds: i * 10, depthM: 30 - i * 2.0)]),
    );
    await tester.pumpAndSettle();
    final gesture = await tester.startGesture(tester.getRect(_plot()).center);
    await gesture.moveBy(const Offset(40, 0));
    await tester.pump();
    expect(tester.widget<Text>(find.textContaining('↑')).style!.color, ChartPalette.of(ThemeData()).deco);
    await gesture.up();
  });

  test('partial pressures come from the computer, or from the one gas breathed', () {
    final samples = [
      const DiveProfileSample(offsetSeconds: 0, depthM: 0),
      const DiveProfileSample(offsetSeconds: 60, depthM: 20, ndlSeconds: 200 * 60),
    ];
    final nitrox = DiveChartData(samples, gases: const [DiveGas(o2: 32)]);
    final pressures = nitrox.series[ChartLine.pressures]!;
    expect([for (final s in pressures) s.gas], [PressureGas.o2, PressureGas.n2]);
    expect(pressures.first.values.last, closeTo(0.96, 0.001));
    expect(pressures.last.values.last, closeTo(2.04, 0.001));
    expect(nitrox.series[ChartLine.ndl]!.single.values.last, 99);

    final trimix = DiveChartData(samples, gases: const [DiveGas(o2: 21, he: 35)]);
    expect(
      [for (final s in trimix.series[ChartLine.pressures]!) s.gas],
      [PressureGas.o2, PressureGas.n2, PressureGas.he],
    );

    // With a gas switch and no ppO2 from the computer there is nothing honest to draw.
    expect(DiveChartData(samples, gases: const [DiveGas(o2: 21), DiveGas(o2: 50)]).lines, [ChartLine.ndl]);
    final garmin = DiveChartData([
      ...samples.map((s) => DiveProfileSample(offsetSeconds: s.offsetSeconds, depthM: s.depthM, ppo2: 1.2)),
    ]);
    expect(garmin.series[ChartLine.pressures]!.single.values, [1.2, 1.2]);
  });
}
