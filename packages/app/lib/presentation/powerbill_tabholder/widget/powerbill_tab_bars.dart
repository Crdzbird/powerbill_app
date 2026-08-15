import 'package:app/presentation/powerbill_tabholder/widget/powerbill_destinations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The two tab bars, one per platform, built where neither has to know about
/// the pane that may or may not be wrapped around it.
///
/// Split out of `PowerbillNavBar` when the Cupertino one arrived: the widget
/// there is about the floating glass pane and the insets it needs, and these
/// are about what goes inside it. Two concerns in one 124-line file was over
/// the size budget and, more to the point, made the pane logic hard to find.

/// Shorter than the default 80. The floating pane adds its own margins, and
/// at full height it would eat a third of a small phone's screen.
const double frostedTabBarHeight = 64;

Widget materialTabBar(
  BuildContext context,
  int index,
  ValueChanged<int>? onTap,
) {
  final frosted = GlassScope.isActiveIn(context);
  return NavigationBar(
    selectedIndex: index,
    onDestinationSelected: onTap,
    height: frosted ? frostedTabBarHeight : null,
    // The bar has to stop painting its own background, or there is nothing
    // for the blur to show through. The surface tint is a second opaque
    // layer Material adds as content scrolls under it, which would sit
    // between the blur and the icons.
    backgroundColor: frosted ? Colors.transparent : null,
    elevation: frosted ? 0 : null,
    surfaceTintColor: frosted ? Colors.transparent : null,
    destinations: [
      for (final destination in PowerbillDestination.values)
        NavigationDestination(
          icon: Icon(destination.icon),
          selectedIcon: Icon(destination.selectedIcon),
          label: destination.label(context),
          tooltip: destination.label(context),
        ),
    ],
  );
}

/// The real thing on iOS: a `CupertinoTabBar`, which is a different widget
/// rather than a restyled Material one. It sizes its own icons, uses the
/// platform's selected and unselected tints, and puts the label under the
/// glyph at the weight iOS uses, none of which `NavigationBar` does however
/// it is themed.
///
/// Transparent and unbordered when frosted, for the same reason the Material
/// one is: an opaque background is one more layer between the blur and the
/// icons, and the pane already draws the edge.
Widget cupertinoTabBar(
  BuildContext context,
  int index,
  ValueChanged<int>? onTap,
) {
  final frosted = GlassScope.isActiveIn(context);
  return CupertinoTabBar(
    currentIndex: index,
    onTap: onTap,
    backgroundColor: frosted ? Colors.transparent : null,
    border: frosted ? null : const Border(top: BorderSide(width: 0)),
    height: frosted ? frostedTabBarHeight : kBottomNavigationBarHeight,
    items: [
      for (final destination in PowerbillDestination.values)
        BottomNavigationBarItem(
          icon: Icon(destination.icon),
          activeIcon: Icon(destination.selectedIcon),
          label: destination.label(context),
        ),
    ],
  );
}
