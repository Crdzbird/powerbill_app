import 'package:app/presentation/powerbill_tabholder/widget/powerbill_destinations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class PowerbillBody extends StatelessWidget {
  const PowerbillBody({
    required this._index,
    required this._child,
    super.key,
    this._onTap,
  });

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
  ///
  /// It floats, for the same reason the bottom bar does. This was a full-height
  /// `radius: 0` pane pinned to the edge, which is the shape that made the
  /// bottom bar look like nothing was happening: with no margin there is no
  /// content beside the edge to refract, and with no corner there is no rim to
  /// catch the light, so the two things that make the material legible as glass
  /// were both absent. Tablets were the last place in the app still showing it.
  Widget _rail(BuildContext context) {
    final frosted = GlassScope.isActiveIn(context);

    final rail = NavigationRail(
      selectedIndex: _index,
      onDestinationSelected: _onTap,
      labelType: NavigationRailLabelType.all,
      backgroundColor: frosted ? Colors.transparent : null,
      // Deliberately not `elevation: 0`. NavigationRail asserts
      // `elevation == null || elevation > 0`, unlike NavigationBar, which takes
      // zero happily — so the line copied across from the bottom bar crashed
      // the app the moment a device was wide enough to show the rail. Null is
      // the default and already draws nothing; the transparent background is
      // what stops the surface painting over the glass.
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

    final safeLeft = MediaQuery.paddingOf(context).left;
    return Padding(
      // The cutout's strip becomes the pane's outer margin rather than padding
      // inside it, so the glass clears the sensor housing in landscape instead
      // of swallowing it — the rail's version of what the bottom bar does with
      // the home indicator. A floor for the devices that have no inset.
      padding: EdgeInsets.fromLTRB(
        safeLeft > 0 ? safeLeft : PowerbillSpacing.space2,
        PowerbillSpacing.space3,
        0,
        PowerbillSpacing.space3,
      ),
      // Removed inside, or the rail reserves the same strip a second time and
      // the destinations sit off-centre in the pane.
      child: MediaQuery.removePadding(
        context: context,
        removeLeft: true,
        child: Glass(radius: PowerbillRadius.xl, child: rail),
      ),
    );
  }
}
