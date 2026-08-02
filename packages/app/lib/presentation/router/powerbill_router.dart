import 'package:app/presentation/router/constants_router.dart';
import 'package:app/presentation/router/powerbill_screen_enum.dart';
import 'package:app/presentation/router/tabs/powerbill_tab_route.dart';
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
        builder: (_, _) => const SplashScreen(),
      ),
      // Top level, not a child of the dashboard tab.
      //
      // It used to be declared as a sub-route with the absolute path
      // `/settings`. go_router joins a sub-route's path onto its parent's, so
      // the route really lived under `/powerbill/dashboard` and `go('/settings')`
      // matched nothing — `GoException: no routes for location: /settings`.
      //
      // It already carried `parentNavigatorKey: rootNavigatorKey` to render
      // over the shell without the tab bar, which is exactly what a top-level
      // route does, so this is where it belonged.
      GoRoute(
        parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
        path: PowerbillScreenEnum.settings.path,
        name: PowerbillScreenEnum.settings.name,
        builder: (_, _) => const SettingsScreen(),
      ),
      PowerbillTabRoute.powerbillTabRoute,
    ],
  );
}
