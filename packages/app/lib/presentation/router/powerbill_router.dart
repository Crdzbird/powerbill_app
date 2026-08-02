import 'package:app/presentation/router/constants_router.dart';
import 'package:app/presentation/router/powerbill_screen_enum.dart';
import 'package:app/presentation/router/tabs/powerbill_tab_route.dart';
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
      PowerbillTabRoute.powerbillTabRoute,
    ],
  );
}
