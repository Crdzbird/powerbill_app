import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/powerbill_tabholder/widget/powerbill_destinations.dart';
import 'package:flutter/material.dart';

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
    return NavigationBar(
      selectedIndex: _index,
      onDestinationSelected: _onTap,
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
}
