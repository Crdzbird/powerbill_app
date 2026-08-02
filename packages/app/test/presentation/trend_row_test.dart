@TestOn('vm')
library;

import 'package:app/presentation/day_trend/widgets/trend_grid.dart';
import 'package:app/presentation/l10n/arb/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

import '../helpers/repository_harness.dart';

/// The day-trend list, which is where a price band earns its place: twenty-four
/// rows of numbers that answer "what does 14:00 cost" but, without a band,
/// never answer "when should I run the washing machine".
void main() {
  Future<void> pumpGrid(WidgetTester tester, List<String> amounts) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: TrendGrid(
            powerbills: intervalsFrom(
              amounts,
              from: DateTime(2026, 8, 2),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('marks the cheap hours and the peak differently', (tester) async {
    // A cheap night and an expensive evening: the shape of an ordinary
    // Spanish day.
    await pumpGrid(tester, ['0.05', '0.08', '0.12', '0.20', '0.25']);

    expect(
      find.text(PriceBand.cheap.glyph),
      findsWidgets,
      reason: 'nothing marks the hours worth waiting for',
    );
    expect(find.text(PriceBand.top.glyph), findsWidgets);
  });

  testWidgets('a flat day claims no cheap hour', (tester) async {
    // Every hour the same price. Pointing at one would send someone to run
    // the dishwasher at 3am for nothing.
    await pumpGrid(tester, ['0.10', '0.10', '0.10', '0.10']);

    expect(find.text(PriceBand.cheap.glyph), findsNothing);
    expect(find.text(PriceBand.top.glyph), findsNothing);
    expect(find.text(PriceBand.average.glyph), findsWidgets);
  });

  testWidgets('an empty day renders without a band to compute', (tester) async {
    await pumpGrid(tester, []);

    expect(tester.takeException(), isNull);
  });

  testWidgets('a negative price bands as cheap', (tester) async {
    // Spanish wholesale prices go negative on windy Sundays.
    await pumpGrid(tester, ['-0.01', '0.09', '0.18']);

    expect(tester.takeException(), isNull);
    expect(find.text(PriceBand.cheap.glyph), findsWidgets);
  });

  testWidgets('the shimmer list needs no prices at all', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: TrendGrid.shimmer()),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
