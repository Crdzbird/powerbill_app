@TestOn('vm')
library;

import 'package:app/presentation/day_trend/widgets/trend_grid.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

import '../helpers/repository_harness.dart';

/// The unit belongs to the column, not to every figure in it.
///
/// Twenty-four rows used to carry it twice each: once on the taxed price and
/// once on the one under it, forty-eight copies of a string longer than the
/// numbers it qualified, none of which changed from row to row.
void main() {
  Future<void> pumpList(WidgetTester tester, {Locale? locale}) async {
    final rows = intervalsFrom(
      ['0.20669', '0.11490', '-0.00030'],
      from: DateTime(2026, 8, 2),
    );

    tester.view
      ..physicalSize = const Size(390, 844)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        locale: locale ?? const Locale('en'),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: TrendGrid(powerbills: rows)),
      ),
    );
    await tester.pump();
  }

  /// Every string the list renders.
  List<String> rendered(WidgetTester tester) => tester
      .widgetList<Text>(find.byType(Text))
      .map((text) => text.data ?? '')
      .toList();

  testWidgets('the unit is in the header and nowhere else', (tester) async {
    await pumpList(tester);

    final carrying = rendered(tester).where((t) => t.contains('kWh')).toList();
    expect(
      carrying.length,
      2,
      reason: 'one caption per column, and no more: found $carrying',
    );
    expect(carrying.every((t) => t.contains('tax')), isTrue);
  });

  testWidgets('a row is a number and the sign it came with', (tester) async {
    await pumpList(tester);

    expect(find.textContaining('0.20669'), findsWidgets);
    expect(
      find.textContaining('0.20669 '),
      findsNothing,
      reason: 'nothing is appended to a figure any more',
    );
    expect(find.textContaining('-0.00030'), findsWidgets);
  });

  testWidgets('both figures use the language it is read in', (tester) async {
    // The taxed figure was built from `asPrice`, which always writes a point,
    // while the pre-tax one under it used the publisher's label, which in
    // Spanish writes a comma. Every row showed one of each.
    await pumpList(tester, locale: const Locale('es'));

    final figures = rendered(
      tester,
    ).where((t) => t.contains('0,')).toList();
    expect(figures, isNotEmpty, reason: 'Spanish writes a comma');
    expect(
      rendered(tester).where((t) => RegExp(r'\d\.\d').hasMatch(t)),
      isEmpty,
      reason: 'and nothing on the screen writes a point: $figures',
    );
  });
}
