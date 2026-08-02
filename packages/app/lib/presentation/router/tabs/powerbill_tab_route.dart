import 'package:app/presentation/best_hours/screen/best_hours_screen.dart';
import 'package:app/presentation/compare/screen/compare_screen.dart';
import 'package:app/presentation/dashboard/screen/dashboard_screen.dart';
import 'package:app/presentation/day_trend/day_trend_screen.dart';
import 'package:app/presentation/history/screen/history_screen.dart';
import 'package:app/presentation/powerbill_tabholder/screen/powerbill_screen.dart';
import 'package:app/presentation/router/constants_router.dart';
import 'package:app/presentation/router/powerbill_screen_enum.dart';
import 'package:app/presentation/settings/settings_screen.dart';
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
        initialLocation: PowerbillScreenEnum.dashboardTab.path,
        navigatorKey: ConstantsRouter.powerbillNavigatorKey,
        routes: [
          GoRoute(
            path: PowerbillScreenEnum.dashboardTab.path,
            name: PowerbillScreenEnum.dashboardTab.name,
            builder: (_, _) => const DashboardScreen(),
            routes: [
              GoRoute(
                path: PowerbillScreenEnum.dashboardDayTrend.getSegments(1),
                name: PowerbillScreenEnum.dashboardDayTrend.getSegments(1),
                builder: (_, state) => DayTrendScreen(
                  // A `yyyy-MM-dd` string: a calendar day survives a route
                  // hand-off intact, where an instant would not.
                  localDate:
                      (state.extra as Map<String, dynamic>?)?['localDate']
                          as String?,
                ),
              ),
              GoRoute(
                path: PowerbillScreenEnum.dashboardHistory.getSegments(1),
                name: PowerbillScreenEnum.dashboardHistory.getSegments(1),
                builder: (_, _) => const HistoryScreen(),
              ),
              GoRoute(
                parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
                path: PowerbillScreenEnum.settings.path,
                name: PowerbillScreenEnum.settings.path,
                builder: (_, _) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      // Replaces the placeholder that used to sit on this branch.
      StatefulShellBranch(
        navigatorKey: ConstantsRouter.bestHoursNavigatorKey,
        initialLocation: PowerbillScreenEnum.bestHoursTab.path,
        routes: [
          GoRoute(
            path: PowerbillScreenEnum.bestHoursTab.path,
            name: PowerbillScreenEnum.bestHoursTab.name,
            builder: (_, _) => const BestHoursScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        navigatorKey: ConstantsRouter.compareNavigatorKey,
        initialLocation: PowerbillScreenEnum.compareTab.path,
        routes: [
          GoRoute(
            path: PowerbillScreenEnum.compareTab.path,
            name: PowerbillScreenEnum.compareTab.name,
            builder: (_, _) => const CompareScreen(),
          ),
        ],
      ),
    ],
  );
}
