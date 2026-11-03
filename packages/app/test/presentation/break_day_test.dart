@TestOn('vm')
library;

import 'package:app/presentation/day_trend/widgets/trend_chart.dart';
import 'package:app/presentation/day_trend/widgets/trend_grid.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

import '../helpers/repository_harness.dart';

/// The curve and the list, given days the market really produces.
///
/// A day whose every hour is below zero, a day that never moves, and a day
/// with nothing in it at all. The band ramp divides by the day's spread and
/// the y-range is built from its ends, so each of those is a division or a
/// degenerate box waiting to happen.
void main() {
  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    Locale locale = const Locale('en'),
    double textScale = 1.0,
  }) async {
    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData.fromView(
            tester.view,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: Scaffold(body: child),
        ),
      ),
    );
    await tester.pump();
  }

  List<PowerbillEntity> day(List<String> prices) =>
      intervalsFrom(prices, from: DateTime(2026, 8, 2));

  final days = <String, List<PowerbillEntity>>{
    'every hour below zero': day(['-0.01000', '-0.02000', '-0.00500']),
    'a day that never moves': day(['0.15000', '0.15000', '0.15000']),
    'a flat day at exactly zero': day(['0.00000', '0.00000']),
    'one interval and no spread': day(['0.20000']),
    'nothing published': const <PowerbillEntity>[],
  };

  group('the curve', () {
    for (final MapEntry(key: name, value: rows) in days.entries) {
      testWidgets('draws $name', (tester) async {
        await pump(
          tester,
          TrendChart(powerbills: rows, width: 390, height: 300),
        );

        expect(tester.takeException(), isNull, reason: '$name broke it');
        expect(find.byType(TrendChart), findsOneWidget);
      });
    }
  });

  group('the list', () {
    for (final MapEntry(key: name, value: rows) in days.entries) {
      testWidgets('rows $name', (tester) async {
        await pump(tester, TrendGrid(powerbills: rows));
        expect(tester.takeException(), isNull, reason: '$name broke it');
      });
    }

    testWidgets('holds its columns in Arabic at four times the text', (
      tester,
    ) async {
      // The worst combination the list meets: a right-to-left column header
      // over negative figures, with every string at its longest.
      await pump(
        tester,
        TrendGrid(powerbills: days['every hour below zero']!),
        locale: const Locale('ar'),
        textScale: 4,
      );

      expect(tester.takeException(), isNull);
      expect(
        Directionality.of(tester.element(find.byType(TrendGrid))),
        TextDirection.rtl,
      );
    });
  });
}
