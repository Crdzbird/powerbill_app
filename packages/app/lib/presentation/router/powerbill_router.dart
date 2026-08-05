import 'package:app/presentation/discover/discover_screen.dart';
import 'package:app/presentation/legal/privacy_policy_screen.dart';
import 'package:app/presentation/router/constants_router.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:app/presentation/router/tabs/powerbill_tab_route.dart';
import 'package:app/presentation/settings/settings_screen.dart';
import 'package:app/presentation/splash/screen/splash_screen.dart';
import 'package:go_router/go_router.dart';

class PowerbillRouter {
  GoRouter get router => GoRouter(
    navigatorKey: ConstantsRouter.rootNavigatorKey,
    routes: [
      PowerbillRoutes.splash.go(
        parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
        builder: (_, _) => const SplashScreen(),
      ),
      // Top level, not a child of the dashboard tab. It used to be declared
      // as a sub-route holding the absolute path `/settings`, which really
      // put the screen under `/powerbill/dashboard` and left `go('/settings')`
      // matching nothing — `GoException: no routes for location: /settings`.
      // `PowerbillRoute` now rejects that shape at the declaration.
      //
      // It already carried `parentNavigatorKey: rootNavigatorKey` to render
      // over the shell without the tab bar, which is exactly what a top-level
      // route does, so this is where it belonged.
      PowerbillRoutes.settings.go(
        parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
        builder: (_, _) => const SettingsScreen(),
        routes: [
          PowerbillRoutes.privacy.go(
            parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
            builder: (_, _) => const PrivacyPolicyScreen(),
          ),
          PowerbillRoutes.terms.go(
            parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
            builder: (_, _) => const PrivacyPolicyScreen.terms(),
          ),
          PowerbillRoutes.discover.go(
            parentNavigatorKey: ConstantsRouter.rootNavigatorKey,
            builder: (_, _) => const DiscoverScreen(),
          ),
        ],
      ),
      PowerbillTabRoute.powerbillTabRoute,
    ],
  );
}
