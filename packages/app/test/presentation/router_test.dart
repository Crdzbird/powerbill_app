@TestOn('vm')
library;

import 'package:app/presentation/router/powerbill_router.dart';
import 'package:app/presentation/router/powerbill_screen_enum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

/// Every location the app can be sent to, and whether the router knows it.
///
/// `PowerbillScreenEnum` is the single source of navigation targets — the app
/// only ever calls `go`/`push` with `SomeScreen.path`. So if every value here
/// resolves, no navigation in the app can raise
/// `GoException: no routes for location: ...`.
///
/// That exception is exactly what shipped: `settings` was declared as a
/// sub-route of the dashboard tab while carrying the absolute path
/// `/settings`. go_router joins a sub-route's path onto its parent's, so the
/// route really lived under `/powerbill/dashboard` and nothing matched
/// `/settings`.
void main() {
  /// Locations that are containers rather than destinations.
  ///
  /// `powerbillTabView` is the shell's own prefix; the app navigates to the
  /// branches, never to the bare prefix.
  const notDestinations = {PowerbillScreenEnum.powerbillTabView};

  /// Whether [location] matches a route in [router]'s configuration.
  bool resolves(GoRouter router, String location) => router.configuration
      .findMatch(Uri.parse(location))
      .routes
      .isNotEmpty;

  group('every navigable location resolves', () {
    for (final screen in PowerbillScreenEnum.values) {
      if (notDestinations.contains(screen)) continue;

      test('${screen.name} -> ${screen.path}', () {
        final router = PowerbillRouter().router;
        addTearDown(router.dispose);

        expect(
          resolves(router, screen.path),
          isTrue,
          reason:
              'go("${screen.path}") would throw GoException: '
              'no routes for location',
        );
      });
    }
  });

  group('route shape', () {
    late GoRouter router;

    setUp(() {
      router = PowerbillRouter().router;
      addTearDown(router.dispose);
    });

    test('settings sits at the top level, outside the tab shell', () {
      // A settings screen that resolved only under the dashboard branch would
      // still "work" from the dashboard and fail from every other tab.
      expect(resolves(router, PowerbillScreenEnum.settings.path), isTrue);
      expect(
        resolves(router, '/powerbill/dashboard/settings'),
        isFalse,
        reason: 'settings must not also hang off the dashboard branch',
      );
    });

    test('day trend and history stay under the dashboard branch', () {
      // These are pushed on top of the dashboard and keep the tab bar, so
      // unlike settings they are genuinely nested.
      expect(
        PowerbillScreenEnum.dashboardDayTrend.path,
        startsWith(PowerbillScreenEnum.dashboardTab.path),
      );
      expect(
        PowerbillScreenEnum.dashboardHistory.path,
        startsWith(PowerbillScreenEnum.dashboardTab.path),
      );
      expect(
        resolves(router, PowerbillScreenEnum.dashboardDayTrend.path),
        isTrue,
      );
      expect(
        resolves(router, PowerbillScreenEnum.dashboardHistory.path),
        isTrue,
      );
    });

    test('each tab branch has its own reachable root', () {
      for (final tab in [
        PowerbillScreenEnum.dashboardTab,
        PowerbillScreenEnum.bestHoursTab,
        PowerbillScreenEnum.compareTab,
      ]) {
        expect(resolves(router, tab.path), isTrue, reason: tab.name);
      }
    });

    test('an unknown location does not resolve', () {
      // Guards the helper itself: a matcher that returned true for everything
      // would make every assertion above vacuous.
      expect(resolves(router, '/nope'), isFalse);
    });
  });

  group('PowerbillScreenEnum', () {
    test('every path is absolute and unique', () {
      final paths = PowerbillScreenEnum.values.map((s) => s.path).toList();
      for (final path in paths) {
        expect(path, startsWith('/'), reason: path);
      }
      expect(paths.toSet(), hasLength(paths.length));
    });

    test('getSegments returns the trailing segments used by sub-routes', () {
      expect(PowerbillScreenEnum.dashboardDayTrend.getSegments(1), 'day_trend');
      expect(PowerbillScreenEnum.dashboardHistory.getSegments(1), 'history');
      // Sub-route paths must be relative, or go_router nests them twice.
      expect(
        PowerbillScreenEnum.dashboardHistory.getSegments(1),
        isNot(startsWith('/')),
      );
    });
  });
}
