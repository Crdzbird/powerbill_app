import 'package:app/presentation/dashboard/screen/dashboard_screen.dart';
import 'package:app/presentation/day_trend/day_trend_screen.dart';
import 'package:app/presentation/router/constants_router.dart';
import 'package:app/presentation/router/powerbill_screen_enum.dart';
import 'package:app/presentation/settings/settings_screen.dart';
import 'package:app/presentation/splash/screen/splash_screen.dart';
import 'package:go_router/go_router.dart';

class PowerbillRouter {
  GoRouter get router => GoRouter(
    navigatorKey: ConstantsRouter.rootNavigatorKey,
    routes: [
      GoRoute(
        parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
        path: PowerbillScreenEnum.splash.path,
        name: PowerbillScreenEnum.splash.name,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
        path: PowerbillScreenEnum.dashboard.path,
        name: PowerbillScreenEnum.dashboard.name,
        builder: (_, __) => const DashboardScreen(),
        routes: [
          GoRoute(
            parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
            path: PowerbillScreenEnum.settings.getSegments(1),
            name: PowerbillScreenEnum.settings.getSegments(1),
            builder: (_, __) => const SettingsScreen(),
          ),
          GoRoute(
            parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
            path: PowerbillScreenEnum.dayTrend.getSegments(1),
            name: PowerbillScreenEnum.dayTrend.getSegments(1),
            builder:
                (_, state) => DayTrendScreen(
                  date:
                      (state.extra as Map<String, dynamic>?)?['date']
                          as DateTime?,
                ),
          ),
        ],
      ),
    ],
  );
}
