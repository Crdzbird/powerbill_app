import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// An [AppBar] made of the app's chrome material, floating over the page.
///
/// Floats for the same reason the tab bar does: glass is legible as glass at
/// its edges, and an edge-to-edge square bar keeps three of its four
/// off-screen. Inset and rounded, it reads as a pane over the content rather
/// than as the background of the top strip.
///
/// The pane starts *below* the status bar, so the clock sits on the page and
/// not on the glass — which is what iOS does, and what stops the pane looking
/// like a lid jammed against the top edge. `primary: false` is how the inner
/// [AppBar] is talked out of reserving that strip again, the [SafeArea]
/// outside having already spent it.
///
/// Not wrapped at all when the material is off, rather than wrapped in the
/// solid fallback: a bar that never had glass must render exactly as before.
class GlassAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GlassAppBar({
    required this.title,
    super.key,
    this.actions,
    this.leading,
    this.centerTitle,
  });

  /// The bar's title.
  final Widget title;

  /// Trailing actions.
  final List<Widget>? actions;

  /// Leading widget; defaults to the platform's back affordance.
  final Widget? leading;

  /// Whether to centre the title.
  final bool? centerTitle;

  /// The gap between the pane and everything around it.
  static const double _margin = PowerbillSpacing.space2;

  /// Reserves the margins unconditionally: [preferredSize] has no context to
  /// ask whether the material is on, and a bar whose height changed with a
  /// setting would relayout the screen on every toggle.
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + _margin * 2);

  @override
  Widget build(BuildContext context) {
    final frosted = GlassScope.isActiveIn(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bar = AppBar(
      title: title,
      actions: actions,
      leading: leading,
      centerTitle: centerTitle,
      // The pane takes the status-bar strip as margin, so the bar inside must
      // not reserve it again.
      primary: !frosted,
      backgroundColor: frosted ? Colors.transparent : null,
      surfaceTintColor: frosted ? Colors.transparent : null,
      elevation: frosted ? 0 : null,
      scrolledUnderElevation: frosted ? 0 : null,
      // AppBar infers the status-bar icon colour from its own background, and
      // a transparent one reads as dark — so it chose white icons and put them
      // on light glass, where they vanished. Say what the backdrop is rather
      // than let it be guessed from a colour deliberately not there.
      systemOverlayStyle: frosted
          ? (isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          : null,
    );

    if (!frosted) return bar;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.all(_margin),
        child: Glass(radius: PowerbillRadius.xl, child: bar),
      ),
    );
  }
}

/// The same material behind a [SliverAppBar].
///
/// A sliver cannot be wrapped, so the glass goes in `flexibleSpace` — behind
/// the bar's content, filling the same box, inset so it floats like every
/// other pane. Null when the material is off, which is what `flexibleSpace`
/// expects for "nothing here".
Widget? glassFlexibleSpace(BuildContext context) {
  if (!GlassScope.isActiveIn(context)) return null;
  return const Padding(
    padding: EdgeInsets.all(PowerbillSpacing.space2),
    child: Glass(radius: PowerbillRadius.xl, child: SizedBox.expand()),
  );
}
