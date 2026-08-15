import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final class ConstantsRouter {
  static final rootNavigatorKey = GlobalKey<NavigatorState>();
  static final powerbillNavigatorKey = GlobalKey<NavigatorState>();
  static final bestHoursNavigatorKey = GlobalKey<NavigatorState>();
  static final compareNavigatorKey = GlobalKey<NavigatorState>();
  static final powerbillTabNavigatorKey =
      GlobalKey<StatefulNavigationShellState>(
        debugLabel: 'PowerbillTabNavigator',
      );
}
