import 'package:app/presentation/powerbill_tabholder/widget/powerbill_tab_bars.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The tab bar, as a floating pane when the glass material is on.
///
/// ## Why it floats
///
/// The first version was full-bleed and square-cornered, and it read as a
/// plain bar however good the shader behind it was. That is a shape problem
/// rather than a rendering one: an edge-to-edge slab has its left and right
/// edges off-screen and no curve anywhere, so the only boundary the light can
/// catch is the top one. Glass is legible as glass at its *edges* — that is
/// where refraction bends, where the rim brightens, where you can see content
/// both beside it and through it.
///
/// Inset and heavily rounded, it becomes a pane sitting over the page, which
/// is what the material is imitating and what iOS itself does with a tab bar.
///
/// Off, it is exactly the bar it always was: full width, square, opaque.
/// Nothing about the floating shape makes sense without the material, and a
/// platform that never had glass must not inherit its layout.
class PowerbillNavBar extends StatelessWidget {
  const PowerbillNavBar({super.key, this._index = 0, this._onTap});

  final int _index;
  final ValueChanged<int>? _onTap;

  @override
  Widget build(BuildContext context) {
    // The rail takes over above 600, and only one of the two may be present.
    if (context.breakpoint.usesNavigationRail) {
      return const SizedBox.shrink();
    }
    final frosted = GlassScope.isActiveIn(context);
    // Each platform's own tab bar, not one dressed as the other. Both go
    // inside the same glass pane below, which is the part that is this app's
    // rather than either platform's.
    final bar = context.isApple
        ? cupertinoTabBar(context, _index, _onTap)
        : materialTabBar(context, _index, _onTap);

    // Deliberately not wrapped when the effect is off, rather than wrapped in
    // the solid fallback: an Android bar must render exactly as it did before
    // any of this existed.
    if (!frosted) return bar;

    final safeBottom = MediaQuery.paddingOf(context).bottom;
    return Padding(
      // The home indicator's strip becomes the pane's bottom margin instead of
      // padding inside it, so the glass clears the indicator rather than
      // swallowing it. A floor for the devices that have no indicator at all.
      padding: EdgeInsets.fromLTRB(
        PowerbillSpacing.space3,
        0,
        PowerbillSpacing.space3,
        safeBottom > 0 ? safeBottom : PowerbillSpacing.space2,
      ),
      // Removed inside, or NavigationBar reserves the indicator's strip a
      // second time and the icons ride up inside the pane.
      child: MediaQuery.removePadding(
        context: context,
        removeBottom: true,
        child: Glass(radius: PowerbillRadius.xl, child: bar),
      ),
    );
  }
}
