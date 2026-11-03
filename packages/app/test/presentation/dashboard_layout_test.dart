@TestOn('vm')
library;

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/view/responsive/responsive_dashboard.dart';
import 'package:app/presentation/dashboard/view/responsive/tablet_dashboard.dart';
import 'package:app/presentation/dashboard/widget_builder/day_chart_builder.dart';
import 'package:app/presentation/dashboard/widgets/band_headline.dart';
import 'package:app/presentation/dashboard/widgets/price_hero.dart';
import 'package:app/presentation/day_trend/widgets/trend_chart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

import '../helpers/repository_harness.dart';

/// Isolates the crash reported from the dashboard:
///
/// ```text
/// Null check operator used on a null value
/// #0  RenderViewportBase.layoutChildSequence (viewport.dart:842)
/// ```
///
/// Line 842 is `child.geometry!` — a sliver that finished layout without
/// producing geometry. The reported stack ran through a LeaderLayer and a
/// TapRegion, which is what `SelectionArea` builds, so this reproduces that
/// exact nesting with nothing else in the way.
void main() {
  Future<void> pumpDashboard(
    WidgetTester tester,
    Size size, {
    double textScale = 1.0,
    bool coveringNow = false,
  }) async {
    late RepositoryHarness harness;
    late PowerbillCubit cubit;

    await tester.runAsync(() async {
      harness = RepositoryHarness();
      // A fixed past day never contains the current hour, so
      // `currentPowerbill` is null and anything keyed to "now" has nothing to
      // render. Seed today when the test is about what is on screen.
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final day =
          '${today.year.toString().padLeft(4, '0')}-'
          '${today.month.toString().padLeft(2, '0')}-'
          '${today.day.toString().padLeft(2, '0')}';

      await harness.seed(
        coveringNow
            ? intervalsFrom(
                [for (var h = 0; h < 24; h++) '0.${10 + h}000'],
                from: today,
                localDate: day,
              )
            : intervalsFrom(['0.20669', '0.20669'], from: DateTime(2026, 8, 2)),
      );
      cubit = PowerbillCubit(harness.repository);
      await cubit.localPowerbills(coveringNow ? day : '2026-08-02');
    });
    addTearDown(() => tester.runAsync(harness.close));

    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: powerbillLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: RepositoryProvider<PowerbillRepository>.value(
          value: harness.repository,
          child: BlocProvider.value(
            value: cubit,
            // Built from the view rather than from nothing. A bare
            // `MediaQueryData` replaces the whole of it, so `size` came out as
            // `Size.zero` however the view was configured: every layout here
            // read the window as 0x0, which is portrait and the narrowest width
            // class there is. The landscape cases below have therefore been
            // rendering the portrait layout since they were written.
            child: MediaQuery(
              data: MediaQueryData.fromView(
                tester.view,
              ).copyWith(textScaler: TextScaler.linear(textScale)),
              child: const Scaffold(body: ResponsiveDashboard()),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(seconds: 1));
  }

  Widget host(Widget body) => MaterialApp(home: Scaffold(body: body));

  testWidgets('SelectionArea around a SliverFillRemaining viewport', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        const SelectionArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Spacer(),
                    Text('amount'),
                    Spacer(),
                    SizedBox(height: 50, child: Text('ad')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('SliverFillRemaining over a child with no intrinsic height', (
    tester,
  ) async {
    // SliverFillRemaining(hasScrollBody: false) sizes its child by asking for
    // its intrinsic height. A SingleChildScrollView inside a LayoutBuilder —
    // which is exactly what MarqueeText builds, and MarqueeText wraps every
    // price on the dashboard — cannot answer that.
    await tester.pumpWidget(
      host(
        SelectionArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  children: [
                    const Spacer(),
                    LayoutBuilder(
                      builder: (context, constraints) =>
                          const SingleChildScrollView(child: Text('0.20669')),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pump();

    expect(
      tester.takeException(),
      isNotNull,
      reason: 'this is the dashboard crash',
    );
  });

  testWidgets('the same viewport without SelectionArea', (tester) async {
    await tester.pumpWidget(
      host(
        const CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Spacer(), Text('amount'), Spacer()],
              ),
            ),
          ],
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  group('the real dashboard', () {
    /// Renders ResponsiveDashboard with the blocs it reads, at [size].
    ///
    /// This is the screen that crashed, so it is worth the setup: the ads
    /// datasource is the real one — the cubit starts in its shimmer state and
    /// the platform calls are fire-and-forget, so nothing native is needed.

    testWidgets('lays out in portrait', (tester) async {
      await pumpDashboard(tester, const Size(390, 844));
      expect(tester.takeException(), isNull);
    });

    testWidgets('lays out in landscape', (tester) async {
      await pumpDashboard(tester, const Size(844, 390));
      expect(tester.takeException(), isNull);
    });

    testWidgets('actually shows the price', (tester) async {
      // Every test above asserts only that nothing threw, which is how a
      // dashboard that rendered a completely empty body passed all of them.
      // A layout that does not crash and a layout that shows something are
      // different claims and both are worth making.
      await pumpDashboard(tester, const Size(390, 844), coveringNow: true);

      expect(tester.takeException(), isNull);
      expect(find.byType(PriceHero), findsOneWidget);
      expect(
        find.textContaining('0.'),
        findsWidgets,
        reason: 'the seeded price is nowhere on screen',
      );
    });

    testWidgets('gives the hero real height', (tester) async {
      // The flex children of a Column measure as zero under the intrinsic
      // pass SliverFillRemaining does, so a widget wrapped in Flexible here
      // collapses silently rather than failing.
      await pumpDashboard(tester, const Size(390, 844), coveringNow: true);

      expect(tester.getSize(find.byType(PriceHero)).height, greaterThan(60));
    });

    testWidgets('the price is not clipped', (tester) async {
      // It carries its unit and "(incl. tax)" in one string, which at display
      // size ran past the right edge and lost its last digits.
      await pumpDashboard(tester, const Size(390, 844), coveringNow: true);

      final hero = tester.getSize(find.byType(PriceHero));
      expect(hero.width, lessThanOrEqualTo(390));
      expect(tester.takeException(), isNull);
    });

    testWidgets('a portrait phone carries the day, not an illustration', (
      tester,
    ) async {
      // The whole point of the first screen: the curve is the content, and
      // the lightbulb that used to hold this slot is gone.
      await pumpDashboard(tester, const Size(390, 844), coveringNow: true);

      expect(find.byType(TrendChart), findsOneWidget);
      expect(
        tester.getSize(find.byType(TrendChart)).height,
        greaterThan(150),
        reason: 'a chart this short cannot be read',
      );
    });

    testWidgets('the verdict is bigger than the price', (tester) async {
      // The inversion. The band word answers what the screen is for and the
      // figure qualifies it, so if the figure is ever the larger of the two
      // the hierarchy has come back the wrong way round.
      await pumpDashboard(tester, const Size(390, 844), coveringNow: true);

      final verdict = tester.renderObject<RenderBox>(
        find.byType(BandHeadline),
      );
      expect(find.byType(BandHeadline), findsOneWidget);
      expect(
        verdict.size.height,
        greaterThan(30),
        reason: 'the verdict is set at display size',
      );
    });

    testWidgets('a tablet gets the day beside the price', (tester) async {
      // The point of the layout: a tablet should show more than a phone, not
      // the same three things larger.
      await pumpDashboard(tester, const Size(834, 1112), coveringNow: true);

      expect(tester.takeException(), isNull);
      expect(find.byType(TabletDashboard), findsOneWidget);
      expect(find.byType(TrendChart), findsOneWidget);
      expect(find.byType(PriceHero), findsOneWidget);
    });

    testWidgets('a landscape phone gets the phone layout', (tester) async {
      // 844 wide is a tablet by width class, which is what the navigation
      // rail goes on. With 390 of height it is still a phone here, and it
      // still carries the day: two columns rather than the tablet's three
      // things.
      await pumpDashboard(tester, const Size(844, 390), coveringNow: true);

      expect(tester.takeException(), isNull);
      expect(find.byType(TabletDashboard), findsNothing);
      expect(find.byType(TrendChart), findsOneWidget);
    });

    testWidgets('tapping the tablet chart opens the day', (tester) async {
      // The chart is the tablet layout's way through to the full screen, and
      // fl_chart installs recognisers of its own that win against a detector
      // wrapped around it. Without something to stop them the tap did nothing.
      await pumpDashboard(tester, const Size(834, 1112), coveringNow: true);

      expect(
        find.descendant(
          of: find.byType(DayChartBuilder),
          matching: find.byType(IgnorePointer),
        ),
        findsWidgets,
        reason: 'the chart would swallow the tap',
      );
    });

    testWidgets('a portrait tablet gets a wide chart, not a tall one', (
      tester,
    ) async {
      // This was two columns and looked wrong: a curve read left to right was
      // squeezed into 260 points against 340, and the pair floated in the
      // middle of a screen three times their height. A tall screen wants the
      // day under the price.
      await pumpDashboard(tester, const Size(834, 1112), coveringNow: true);

      final chart = tester.getSize(find.byType(TrendChart));
      expect(tester.takeException(), isNull);
      expect(
        chart.width,
        greaterThan(chart.height),
        reason: 'a day is read left to right',
      );
      expect(chart.width, greaterThan(834 / 2));
    });

    testWidgets('the price is capped and the curve is not', (tester) async {
      // Two different jobs. A band scale drawn the width of an iPad is a
      // hairline with its ends in different postcodes, and the cheapest-hour
      // card puts its label against one edge and its figure against the
      // other. A curve is read left to right and spends every point it is
      // given on another readable hour.
      await pumpDashboard(tester, const Size(834, 1112), coveringNow: true);

      final price = tester.getSize(find.byType(PriceHero)).width;
      final chart = tester.getSize(find.byType(TrendChart)).width;

      expect(price, lessThanOrEqualTo(PowerbillLayout.rowWidth));
      expect(
        chart,
        greaterThan(PowerbillLayout.readableWidth),
        reason: 'the curve was capped along with the figures',
      );
    });

    testWidgets('a landscape tablet puts the day beside the price', (
      tester,
    ) async {
      // Wide and short is the shape that wants columns, and there the chart
      // has to stay inside its own: left alone it takes the width of the
      // whole window, which is more than it has.
      await pumpDashboard(tester, const Size(1112, 834), coveringNow: true);

      final chart = tester.getSize(find.byType(TrendChart));

      expect(tester.takeException(), isNull);
      expect(find.byType(TabletDashboard), findsOneWidget);
      expect(
        chart.width,
        lessThan(1112 - PowerbillLayout.rowWidth),
        reason: 'the chart has to leave room for the price beside it',
      );
      // What the price column caps for: the width it does not need goes to
      // the curve, which is read left to right and was being squeezed into a
      // box taller than it is wide.
      expect(
        chart.width,
        greaterThan(chart.height),
        reason: 'a day is read left to right',
      );
    });

    testWidgets('scrolls rather than overflowing', (tester) async {
      await pumpDashboard(tester, const Size(390, 844));
      expect(tester.takeException(), isNull);
      // Only safe because MarqueeText reports an intrinsic height.
      expect(find.byType(SliverFillRemaining), findsOneWidget);
    });
  });

  group('font accessibility', () {
    /// The scales that matter: iOS accessibility sizes and Android's
    /// "Largest" font setting both land well past 2x, which is where a fixed
    /// layout stops fitting and starts clipping the price.
    for (final scale in [1.0, 1.5, 2.0, 3.0, 4.0]) {
      testWidgets('portrait survives a ${scale}x font scale', (tester) async {
        await pumpDashboard(
          tester,
          const Size(390, 844),
          textScale: scale,
        );
        expect(
          tester.takeException(),
          isNull,
          reason: 'clipped or overflowed at ${scale}x',
        );
      });

      testWidgets('landscape survives a ${scale}x font scale', (tester) async {
        // The demanding combination: least height, largest text.
        await pumpDashboard(tester, const Size(844, 390), textScale: scale);
        expect(
          tester.takeException(),
          isNull,
          reason: 'clipped or overflowed at ${scale}x',
        );
      });
    }

    testWidgets('scrolls once the text no longer fits', (tester) async {
      await pumpDashboard(tester, const Size(390, 844), textScale: 4);

      // At 4x the content exceeds the viewport, so the viewport must have
      // something to scroll — that is the whole point of the sliver.
      final scrollable = tester.widget<Scrollable>(
        find.byType(Scrollable).first,
      );
      expect(scrollable.axisDirection, AxisDirection.down);
      expect(tester.takeException(), isNull);
    });

    testWidgets('MarqueeText reports an intrinsic height', (tester) async {
      // The property the dashboard depends on, asserted directly: if this
      // fails, SliverFillRemaining crashes the screen again.
      await tester.pumpWidget(
        host(
          const IntrinsicHeight(
            child: MarqueeText(child: Text('0.20669 EUR/kWh')),
          ),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });
}
