import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/powerbill_tabholder/widget/powerbill_destinations.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class PowerbillNavBar extends StatelessWidget {
  const PowerbillNavBar({super.key, int index = 0, ValueChanged<int>? onTap})
    : _index = index,
      _onTap = onTap;

  final int _index;
  final ValueChanged<int>? _onTap;

  @override
  Widget build(BuildContext context) {
    // The rail takes over above 600, and only one of the two may be present.
    if (context.breakpoint.usesNavigationRail) {
      return const SizedBox.shrink();
    }
    final frosted = GlassScope.isActiveIn(context);

    final bar = NavigationBar(
      selectedIndex: _index,
      onDestinationSelected: _onTap,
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

    // Deliberately not wrapped when the effect is off, rather than wrapped in
    // the solid fallback: an Android bar must render exactly as it did before
    // any of this existed.
    if (!frosted) return bar;
    return Glass(radius: 0, child: bar);
  }
}
