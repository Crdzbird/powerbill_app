@TestOn('vm')
library;

import 'package:app/presentation/router/powerbill_route.dart';
import 'package:app/presentation/router/powerbill_router.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

/// Every location the app can be sent to, and whether the router knows it.
///
/// `PowerbillRoutes` is the single source of navigation targets — the app
/// only ever calls `go`/`push` with `SomeRoute.path`. So if every entry here
/// resolves, no navigation in the app can raise
/// `GoException: no routes for location: ...`.
///
/// That exception is exactly what shipped: `settings` was declared as a
/// sub-route of the dashboard tab while carrying the absolute path
/// `/settings`. go_router joins a sub-route's path onto its parent's, so the
/// route really lived under `/powerbill/dashboard` and nothing matched
/// `/settings`.
void main() {
  /// Whether [location] matches a route in [router]'s configuration.
  bool resolves(GoRouter router, String location) => router.configuration
      .findMatch(Uri.parse(location))
      .routes
      .isNotEmpty;

  group('every navigable location resolves', () {
    for (final screen in PowerbillRoutes.all) {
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
      expect(resolves(router, PowerbillRoutes.settings.path), isTrue);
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
        PowerbillRoutes.dayTrend.path,
        startsWith(PowerbillRoutes.dashboard.path),
      );
      expect(
        PowerbillRoutes.history.path,
        startsWith(PowerbillRoutes.dashboard.path),
      );
      expect(
        resolves(router, PowerbillRoutes.dayTrend.path),
        isTrue,
      );
      expect(
        resolves(router, PowerbillRoutes.history.path),
        isTrue,
      );
    });

    test('each tab branch has its own reachable root', () {
      for (final tab in [
        PowerbillRoutes.dashboard,
        PowerbillRoutes.bestHours,
        PowerbillRoutes.compare,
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

  group('the route registry', () {
    test('every location is absolute and unique', () {
      final paths = PowerbillRoutes.all.map((s) => s.path).toList();
      for (final path in paths) {
        expect(path, startsWith('/'), reason: path);
      }
      expect(paths.toSet(), hasLength(paths.length));
    });

    test('every name is unique, since go_router keys on it', () {
      final names = PowerbillRoutes.all.map((s) => s.name).toList();
      expect(names.toSet(), hasLength(names.length));
    });

    test('a nested route declares a relative segment', () {
      // The property the whole type exists to hold: what go_router is given
      // for a child must be relative, or the child lands at parent + path and
      // the location that was written matches nothing.
      for (final route in PowerbillRoutes.all.where((r) => r.parent != null)) {
        expect(route.segment, isNot(startsWith('/')), reason: route.name);
      }
      expect(PowerbillRoutes.dayTrend.segment, 'day_trend');
      expect(PowerbillRoutes.history.segment, 'history');
    });

    test('a nested location is derived, not written out', () {
      expect(
        PowerbillRoutes.dayTrend.path,
        '${PowerbillRoutes.dashboard.path}/day_trend',
      );
    });

    test('declaring a child with an absolute segment is rejected', () {
      // Asserts are on in tests, which is where this is meant to fire — the
      // mistake is caught at the declaration rather than at navigation time.
      expect(
        () => PowerbillRoutes.dashboard.child(
          name: 'oops',
          segment: '/settings',
        ),
        throwsA(isA<AssertionError>()),
      );
    });

    test('declaring a top-level route with a relative segment is rejected', () {
      expect(
        () => PowerbillRoute.root(name: 'oops', segment: 'settings'),
        throwsA(isA<AssertionError>()),
      );
    });
  });
}
