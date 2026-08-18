import 'package:app/presentation/router/powerbill_route.dart';
import 'package:go_router/go_router.dart';

/// Every screen the app can navigate to.
///
/// A route that is not listed here cannot be reached, and one that is listed
/// but not wired into the router fails `router_test`.
abstract final class PowerbillRoutes {
  /// The shell that owns the tab bar. Not a route itself — the tabs are
  /// branches of a [StatefulShellRoute], which has no path of its own.
  static const shell = '/powerbill';

  static final splash = PowerbillRoute.root(name: 'splash', segment: '/');

  static final dashboard = PowerbillRoute.root(
    name: 'dashboardTab',
    segment: '$shell/dashboard',
  );

  static final bestHours = PowerbillRoute.root(
    name: 'bestHoursTab',
    segment: '$shell/best_hours',
  );

  static final compare = PowerbillRoute.root(
    name: 'compareTab',
    segment: '$shell/compare',
  );

  /// Top level, deliberately: it renders over the shell without the tab bar,
  /// and it is reached with `push` so the back gesture returns to the tab it
  /// was opened from rather than exiting the app.
  static final settings = PowerbillRoute.root(
    name: 'settings',
    segment: '/settings',
  );

  /// Sits under settings, which is where it is opened from.
  static final PowerbillRoute privacy = settings.child(
    name: 'privacy',
    segment: 'privacy',
  );

  /// Sits under settings alongside the privacy policy.
  static final PowerbillRoute terms = settings.child(
    name: 'terms',
    segment: 'terms',
  );

  /// The tour of what the app can do, opened from Settings.
  static final PowerbillRoute discover = settings.child(
    name: 'discover',
    segment: 'discover',
  );

  static final PowerbillRoute dayTrend = dashboard.child(
    name: 'dayTrend',
    segment: 'day_trend',
  );

  static final PowerbillRoute history = dashboard.child(
    name: 'history',
    segment: 'history',
  );

  /// Under Best hours, because it is the same question asked by somebody with
  /// a car: the cheapest hours, except a charge does not need them in a row.
  static final PowerbillRoute charge = bestHours.child(
    name: 'charge',
    segment: 'charge',
  );

  /// Every declared route, in no particular order.
  static final List<PowerbillRoute> all = [
    splash,
    dashboard,
    bestHours,
    compare,
    settings,
    privacy,
    terms,
    discover,
    dayTrend,
    history,
    charge,
  ];
}
