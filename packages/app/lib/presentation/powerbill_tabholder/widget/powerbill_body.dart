import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/powerbill_tabholder/widget/powerbill_destinations.dart';
import 'package:flutter/material.dart';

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
    if (context.deviceType == (true, false, false)) return _child;
    return Row(
      children: [
        NavigationRail(
          selectedIndex: _index,
          onDestinationSelected: _onTap,
          labelType: NavigationRailLabelType.all,
          destinations: [
            for (final destination in PowerbillDestination.values)
              NavigationRailDestination(
                icon: Icon(destination.icon),
                selectedIcon: Icon(destination.selectedIcon),
                label: Text(destination.label(context)),
              ),
          ],
        ),
        const VerticalDivider(thickness: 1, width: 1),
        Flexible(child: _child),
      ],
    );
  }
}
