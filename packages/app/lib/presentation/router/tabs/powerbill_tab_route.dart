import 'package:app/presentation/best_hours/screen/best_hours_screen.dart';
import 'package:app/presentation/charge/screen/charge_screen.dart';
import 'package:app/presentation/compare/screen/compare_screen.dart';
import 'package:app/presentation/dashboard/screen/dashboard_screen.dart';
import 'package:app/presentation/day_trend/day_trend_screen.dart';
import 'package:app/presentation/history/screen/history_screen.dart';
import 'package:app/presentation/powerbill_tabholder/screen/powerbill_screen.dart';
import 'package:app/presentation/router/constants_router.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:go_router/go_router.dart';

final class PowerbillTabRoute {
  factory PowerbillTabRoute() => _self;

  PowerbillTabRoute._internal();
  static final PowerbillTabRoute _self = PowerbillTabRoute._internal();

  static final powerbillTabRoute = StatefulShellRoute.indexedStack(
    key: ConstantsRouter.powerbillTabNavigatorKey,
    parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
    builder: (_, _, navigationShell) =>
        PowerbillScreen(navigationShell: navigationShell),
    branches: [
      StatefulShellBranch(
        initialLocation: PowerbillRoutes.dashboard.path,
        navigatorKey: ConstantsRouter.powerbillNavigatorKey,
        routes: [
          PowerbillRoutes.dashboard.go(
            builder: (_, _) => const DashboardScreen(),
            routes: [
              PowerbillRoutes.dayTrend.go(
                builder: (_, state) => DayTrendScreen(
                  // A `yyyy-MM-dd` string: a calendar day survives a route
                  // hand-off intact, where an instant would not.
                  localDate:
                      (state.extra as Map<String, dynamic>?)?['localDate']
                          as String?,
                ),
              ),
              PowerbillRoutes.history.go(
                builder: (_, _) => const HistoryScreen(),
              ),
            ],
          ),
        ],
      ),
      // Replaces the placeholder that used to sit on this branch.
      StatefulShellBranch(
        navigatorKey: ConstantsRouter.bestHoursNavigatorKey,
        initialLocation: PowerbillRoutes.bestHours.path,
        routes: [
          PowerbillRoutes.bestHours.go(
            builder: (_, _) => const BestHoursScreen(),
            routes: [
              PowerbillRoutes.charge.go(
                builder: (_, _) => const ChargeScreen(),
              ),
            ],
          ),
        ],
      ),
      StatefulShellBranch(
        navigatorKey: ConstantsRouter.compareNavigatorKey,
        initialLocation: PowerbillRoutes.compare.path,
        routes: [
          PowerbillRoutes.compare.go(builder: (_, _) => const CompareScreen()),
        ],
      ),
    ],
  );
}
