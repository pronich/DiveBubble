import 'package:divebubble/domain/entities/dive_log_entry.dart';
import 'package:divebubble/l10n/app_localizations.dart';
import 'package:divebubble/ui/features/profile/views/dive_profile_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget host(List<DiveProfileSample> samples) => MaterialApp(
  locale: const Locale('ru'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: DiveProfileChart(samples: samples)),
);

void main() {
  testWidgets('dragging reads time, depth, speed and the chosen value', (tester) async {
    await tester.pumpWidget(
      host([
        for (var i = 0; i <= 60; i++)
          DiveProfileSample(
            offsetSeconds: i * 10,
            depthM: 20.5,
            temperatureC: 23,
            ndlSeconds: i < 20 ? 600 : null,
            stopDepthM: i < 20 ? null : 6,
          ),
      ]),
    );
    await tester.pumpAndSettle();
    expect(find.text('Глубина'), findsOneWidget);

    Future<TestGesture> dragToMiddle() async {
      final plot = tester.getRect(
        find.descendant(of: find.byType(DiveProfileChart), matching: find.byType(CustomPaint)).first,
      );
      final gesture = await tester.startGesture(plot.center);
      await gesture.moveBy(const Offset(40, 0));
      await tester.pump();
      return gesture;
    }

    var gesture = await dragToMiddle();
    expect(find.text('20,5 м'), findsOneWidget);
    expect(find.text('0 м/мин'), findsOneWidget);
    expect(find.text('23°C'), findsOneWidget);
    await gesture.up();
    await tester.pump();
    expect(find.text('Глубина'), findsOneWidget);

    await tester.tap(find.text('NDL / Деко'));
    await tester.pump();
    gesture = await dragToMiddle();
    expect(find.text('деко 6 м'), findsOneWidget);
    await gesture.up();
    await tester.pumpAndSettle();
  });

  testWidgets('without NDL data there is no tab to switch to', (tester) async {
    await tester.pumpWidget(
      host([for (var i = 0; i < 5; i++) DiveProfileSample(offsetSeconds: i * 60, depthM: 10, temperatureC: 20)]),
    );
    await tester.pumpAndSettle();
    expect(find.text('NDL / Деко'), findsNothing);
    expect(find.text('Температура'), findsOneWidget);
  });
}
