@TestOn('vm')
library;

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/timer/local_timer.dart';
import 'package:app/presentation/dashboard/view/dashboard_view.dart';
import 'package:app/presentation/l10n/arb/app_localizations.dart';
import 'package:app/presentation/router/powerbill_router.dart';
import 'package:app/presentation/router/powerbill_screen_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_ads/google_ads.dart';

import '../helpers/repository_harness.dart';

void main() {
  /// Pumps the real [DashboardView] under a router whose destinations are
  /// stubbed, so a tap exercises the app's own `go`/`push` choice without
  /// dragging in every screen's dependencies.
  Future<GoRouterHarness> pumpDashboard(WidgetTester tester) async {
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

    return GoRouterHarness(tester: tester, cubit: cubit);
  }

  group('back navigation', () {
    testWidgets('settings can be popped back out of', (tester) async {
      final app = await pumpDashboard(tester);
      await app.pump();

      await app.tapIcon(Icons.settings);

      expect(find.text('settings'), findsOneWidget);
      // The regression: `go` replaces the stack, so the settings screen became
      // the only entry and Android's back gesture exited the app.
      expect(
        app.canPop,
        isTrue,
        reason: 'back from settings must return to the dashboard, not exit',
      );

      await app.pop();
      expect(find.byType(DashboardView), findsOneWidget);
    });

    testWidgets('history can be popped back out of', (tester) async {
      final app = await pumpDashboard(tester);
      await app.pump();

      await app.tapIcon(Icons.calendar_month);

      expect(find.text('history'), findsOneWidget);
      expect(app.canPop, isTrue);

      await app.pop();
      expect(find.byType(DashboardView), findsOneWidget);
    });
  });

  group('route stack depth', () {
    late PowerbillRouter routerFactory;

    setUp(() => routerFactory = PowerbillRouter());

    /// How many routes a location matches. A depth of one means nothing sits
    /// beneath it, so it can only be reached with `push`.
    int depthOf(String location) {
      final router = routerFactory.router;
      addTearDown(router.dispose);
      return router.configuration.findMatch(Uri.parse(location)).routes.length;
    }

    test('settings is top level, so it must be pushed', () {
      expect(depthOf(PowerbillScreenEnum.settings.path), 1);
    });

    test('day trend and history nest under the dashboard', () {
      // These carry a parent in the match stack, so `go` still leaves
      // something to pop back to.
      expect(
        depthOf(PowerbillScreenEnum.dashboardDayTrend.path),
        greaterThan(1),
      );
      expect(
        depthOf(PowerbillScreenEnum.dashboardHistory.path),
        greaterThan(1),
      );
    });
  });
}

/// Drives the real [DashboardView] inside a router with stubbed destinations.
class GoRouterHarness {
  GoRouterHarness({required this.tester, required this.cubit});

  final WidgetTester tester;
  final PowerbillCubit cubit;

  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  late final GoRouter _router = GoRouter(
    navigatorKey: _navigatorKey,
    initialLocation: PowerbillScreenEnum.dashboardTab.path,
    routes: [
      GoRoute(
        path: PowerbillScreenEnum.dashboardTab.path,
        builder: (_, _) => const DashboardView(),
      ),
      GoRoute(
        path: PowerbillScreenEnum.settings.path,
        builder: (_, _) => const Scaffold(body: Text('settings')),
      ),
      GoRoute(
        path: PowerbillScreenEnum.dashboardHistory.path,
        builder: (_, _) => const Scaffold(body: Text('history')),
      ),
      GoRoute(
        path: PowerbillScreenEnum.dashboardDayTrend.path,
        builder: (_, _) => const Scaffold(body: Text('day trend')),
      ),
    ],
  );

  bool get canPop => _router.canPop();

  Future<void> pop() async {
    _router.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> tapIcon(IconData icon) async {
    await tester.tap(find.byIcon(icon));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> pump() async {
    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<GoogleAdsDatasource>.value(
            value: GoogleAds(mobileAds: MobileAds.instance),
          ),
          RepositoryProvider<LocalTimerDatasource>.value(value: LocalTimer()),
        ],
        child: BlocProvider.value(
          value: cubit,
          child: MaterialApp.router(
            routerConfig: _router,
            locale: const Locale('en'),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    addTearDown(_router.dispose);
  }
}
