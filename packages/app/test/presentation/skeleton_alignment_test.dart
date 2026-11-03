@TestOn('vm')
library;

import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/compare/widgets/compare_skeleton.dart';
import 'package:app/presentation/compare/widgets/source_card.dart';
import 'package:app/presentation/widgets/skeleton_card.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// A skeleton that holds the wrong shape is a spinner with extra steps: the
/// whole point of one is that nothing jumps when the content replaces it.
///
/// The first version of these was built from guessed line heights, and the
/// Compare card came out a quarter short, so every card below it arrived
/// somewhere other than where its placeholder had been. This measures the two
/// against each other rather than trusting the arithmetic.
void main() {
  final stats = PriceStats(
    source: 'ree_pvpc',
    date: '2026-11-03',
    count: 24,
    min: Decimal.parse('0.04596'),
    max: Decimal.parse('0.42762'),
    average: Decimal.parse('0.22808'),
    minLabel: '0,04596',
    maxLabel: '0,42762',
    averageLabel: '0,22808',
  );

  Widget host(Widget child) => MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: powerbillLocalizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );

  Future<Size> measure(WidgetTester tester, Widget child, Finder of) async {
    tester.view
      ..physicalSize = const Size(402, 874)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(host(child));
    await tester.pump();
    return tester.getSize(of);
  }

  testWidgets('a source card lands where its placeholder was', (tester) async {
    final real = await measure(
      tester,
      SingleChildScrollView(
        child: SourceCard(comparison: SourceComparison(stats: stats)),
      ),
      find.byType(SourceCard),
    );
    final placeholder = await measure(
      tester,
      const CompareSkeleton(),
      find.byType(SkeletonCard).first,
    );

    expect(
      (placeholder.height - real.height).abs(),
      lessThan(8),
      reason:
          'the card moves by ${placeholder.height - real.height} points '
          'when it loads',
    );
  });

  testWidgets('and the first one starts at the same height', (tester) async {
    // The line of introduction above the cards has to be a line of
    // introduction, not a thinner one: everything below inherits its error.
    await measure(
      tester,
      const CompareSkeleton(),
      find.byType(SkeletonCard).first,
    );
    final top = tester.getTopLeft(find.byType(SkeletonCard).first).dy;

    expect(
      top,
      54,
      reason:
          '12 above, a 20 point bodyMedium line, 2 between, the 16 point '
          'tax note in labelSmall, 4 below',
    );
  });
}
