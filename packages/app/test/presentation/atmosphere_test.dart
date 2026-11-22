@TestOn('vm')
library;

import 'package:app/models/day_shape.dart';
import 'package:app/models/powerbill_list_transformer.dart';
import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/compare/widgets/compare_axis.dart';
import 'package:app/presentation/dashboard/widgets/count_up_price.dart';
import 'package:app/presentation/dashboard/widgets/tomorrow_tile.dart';
import 'package:app/presentation/day_trend/widgets/trend_band_columns.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

import '../helpers/repository_harness.dart';

Widget _host(Widget child, {bool still = false}) => MaterialApp(
  locale: const Locale('en'),
  localizationsDelegates: powerbillLocalizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Builder(
    builder: (context) => MediaQuery(
      data: MediaQuery.of(context).copyWith(disableAnimations: still),
      child: Scaffold(body: child),
    ),
  ),
);

void main() {
  final from = DateTime.utc(2026, 8, 2);

  group('the price counting up', () {
    testWidgets('passes through prices and lands on the exact figure', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(CountUpPrice(amount: Decimal.parse('0.38012'))),
      );
      await tester.pump(const Duration(milliseconds: 60));
      expect(find.textContaining('0.380'), findsNothing);

      await tester.pump(const Duration(seconds: 1));
      expect(find.textContaining('0.380'), findsOneWidget);
    });

    testWidgets('does not count under reduced motion', (tester) async {
      await tester.pumpWidget(
        _host(CountUpPrice(amount: Decimal.parse('0.38012')), still: true),
      );
      await tester.pump();

      expect(find.textContaining('0.380'), findsOneWidget);
    });
  });

  group('the tomorrow tile', () {
    final today = intervalsFrom(['0.20000', '0.20000'], from: from);

    testWidgets('says when before the prices are out', (tester) async {
      await tester.pumpWidget(
        _host(TomorrowTile(today: today, tomorrow: const [])),
      );

      expect(
        find.textContaining(RegExp(r'^After 8:15\sPM$')),
        findsOneWidget,
        reason: 'the publish time, on the clock English reads',
      );
    });

    testWidgets('says which way tomorrow goes once they are', (tester) async {
      final cheaper = intervalsFrom(['0.15000', '0.15000'], from: from);
      await tester.pumpWidget(
        _host(TomorrowTile(today: today, tomorrow: cheaper)),
      );

      expect(find.textContaining('25% below today'), findsOneWidget);
    });

    testWidgets('and calls a cent either way level', (tester) async {
      final level = intervalsFrom(['0.20100', '0.20100'], from: from);
      await tester.pumpWidget(
        _host(TomorrowTile(today: today, tomorrow: level)),
      );

      expect(find.textContaining('About the same as today'), findsOneWidget);
    });
  });

  testWidgets('the fill gives each interval its own band', (tester) async {
    final rows = intervalsFrom(['0.05000', '0.20000', '0.40000'], from: from);
    final spots = rows.toFlSpots();
    late LinearGradient? lit;
    late LinearGradient? spotlit;
    await tester.pumpWidget(
      _host(
        Builder(
          builder: (context) {
            final shape = dayShapeOf(rows);
            lit = bandColumns(context, spots: spots, shape: shape);
            spotlit = bandColumns(
              context,
              spots: spots,
              shape: shape,
              window: (from: spots[2].x, to: spots[3].x),
            );
            return const SizedBox();
          },
        ),
      ),
    );

    expect(lit?.colors, hasLength(6), reason: 'two hard stops per interval');
    expect(lit!.colors.toSet(), hasLength(3));
    expect(
      spotlit!.colors[2].a,
      greaterThan(spotlit!.colors[0].a),
      reason: 'the recommended hour glows and the rest are thinned',
    );
  });

  test('every source is drawn against one axis', () {
    PriceStats stats(String low, String high) => PriceStats(
      min: Decimal.parse(low),
      max: Decimal.parse(high),
      average: Decimal.parse(low),
    );
    final axis = compareAxis([
      SourceComparison(stats: stats('0.046', '0.428')),
      SourceComparison(stats: stats('0.002', '0.313')),
    ]);

    expect(axis?.min, closeTo(0.002, 1e-9));
    expect(axis?.max, closeTo(0.428, 1e-9));
    expect(compareAxis([const SourceComparison(stats: PriceStats())]), isNull);
  });
}
