import 'package:app/presentation/powerbill_tabholder/widget/powerbill_destinations.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The two tab bars, one per platform, built where neither has to know about
/// the pane that may or may not be wrapped around it.
///
/// Split out of `PowerbillNavBar` when the Cupertino one arrived: that widget
/// is about the floating glass pane and the insets it needs, and these are
/// about what goes inside it.

/// Shorter than the default 80. The floating pane adds its own margins, and
/// at full height it would eat a third of a small phone's screen.
const double frostedTabBarHeight = 64;

/// Material's own default, written down so scaling starts from the height
/// the bar would otherwise have had.
const double _materialBarHeight = 80;

/// The size a tab label is set at, used to measure the reader's text scale.
const double _labelSize = 10;

/// The most the bar may grow. Past this it would be taking a third of the
/// screen from the thing the reader came to look at, and `PowerbillNavBar`
/// clamps its labels to the same factor so the two cannot disagree.
const double maxTabBarGrowth = 2;

/// [base], grown with the reader's text size. Both tab bars take a fixed
/// height and neither grows with the label under the glyph, so at the
/// accessibility sizes the label was clipped and the bar overflowed. Measured
/// from a label because the system scaler is not linear.
double tabBarHeight(BuildContext context, double base) {
  final scaled = MediaQuery.textScalerOf(context).scale(_labelSize);
  return base * (scaled / _labelSize).clamp(1.0, maxTabBarGrowth);
}

/// Android's bar. When frosted it stops painting its own background, or there
/// is nothing for the blur to show through, and drops the surface tint, which
/// Material adds as content scrolls under it and would otherwise sit between
/// the blur and the icons.
Widget materialTabBar(
  BuildContext context,
  int index,
  ValueChanged<int>? onTap,
) {
  final frosted = GlassScope.isActiveIn(context);
  return NavigationBar(
    selectedIndex: index,
    onDestinationSelected: onTap,
    height: tabBarHeight(
      context,
      frosted ? frostedTabBarHeight : _materialBarHeight,
    ),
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

/// The real thing on iOS: a `CupertinoTabBar`, a different widget rather than
/// a restyled Material one. It sizes its own icons, uses the platform's
/// tints, and puts the label under the glyph at the weight iOS uses, none of
/// which `NavigationBar` does however it is themed. Transparent and
/// unbordered when frosted, for the same reason the Material one is.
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
    height: tabBarHeight(
      context,
      frosted ? frostedTabBarHeight : kBottomNavigationBarHeight,
    ),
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
