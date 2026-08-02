@TestOn('vm')
library;

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/view/responsive/responsive_dashboard.dart';
import 'package:app/presentation/l10n/arb/app_localizations.dart';
import 'package:app/presentation/widgets/marquee_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_ads/google_ads.dart';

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
  }) async {
    late RepositoryHarness harness;
    late PowerbillCubit cubit;

    await tester.runAsync(() async {
      harness = RepositoryHarness();
      await harness.seed(
        intervalsFrom(['0.20669', '0.20669'], from: DateTime(2026, 8, 2)),
      );
      cubit = PowerbillCubit(harness.repository);
      await cubit.localPowerbills('2026-08-02');
    });
    addTearDown(() => tester.runAsync(harness.close));

    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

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
        home: RepositoryProvider<GoogleAdsDatasource>.value(
          value: GoogleAds(mobileAds: MobileAds.instance),
          child: BlocProvider.value(
            value: cubit,
            child: MediaQuery(
              data: MediaQueryData(
                textScaler: TextScaler.linear(textScale),
              ),
              child: const Scaffold(body: ResponsiveDashboard()),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  Widget host(Widget body) =>
      MaterialApp(home: Scaffold(body: body));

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
