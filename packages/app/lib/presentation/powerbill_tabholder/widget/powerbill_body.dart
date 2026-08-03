import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/powerbill_tabholder/widget/powerbill_destinations.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class PowerbillBody extends StatelessWidget {
  const PowerbillBody({
    required int index,
    required Widget child,
    super.key,
    ValueChanged<int>? onTap,
  }) : _index = index,
       _child = child,
       _onTap = onTap;

  final int _index;
  final ValueChanged<int>? _onTap;
  final Widget _child;

  @override
  Widget build(BuildContext context) {
    // Phones get the bottom bar instead; tablets and desktops get the rail.
    if (!context.breakpoint.usesNavigationRail) return _child;
    return Row(
      children: [
        _rail(context),
        // The divider is the rail's edge when it is opaque. Glass brings its
        // own rim, and two lines side by side read as a seam.
        if (!GlassScope.isActiveIn(context))
          const VerticalDivider(thickness: 1, width: 1),
        Flexible(child: _child),
      ],
    );
  }

  /// The rail, made of the chrome material when it is on.
  ///
  /// Same bargain as the bottom bar: it has to stop painting its own
  /// background or there is nothing for the blur to show through, and it is
  /// left entirely alone when the material is off.
  Widget _rail(BuildContext context) {
    final frosted = GlassScope.isActiveIn(context);

    final rail = NavigationRail(
      selectedIndex: _index,
      onDestinationSelected: _onTap,
      labelType: NavigationRailLabelType.all,
      backgroundColor: frosted ? Colors.transparent : null,
      elevation: frosted ? 0 : null,
      destinations: [
        for (final destination in PowerbillDestination.values)
          NavigationRailDestination(
            icon: Icon(destination.icon),
            selectedIcon: Icon(destination.selectedIcon),
            label: Text(destination.label(context)),
          ),
      ],
    );

    if (!frosted) return rail;
    return Glass(radius: 0, child: rail);
  }
}
