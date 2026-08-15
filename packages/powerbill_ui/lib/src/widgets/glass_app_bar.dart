import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// An [AppBar] made of the app's chrome material, floating over the page.
///
/// Floats for the same reason the tab bar does: glass is legible as glass at
/// its edges, and an edge-to-edge square bar keeps three of its four
/// off-screen. Inset and rounded, it reads as a pane over the content rather
/// than as the background of the top strip.
///
/// The pane reaches the *top edge* and carries the status bar on it. It used to
/// start below the status bar, so the clock sat on the page rather than on the
/// glass. That held only while nothing could pass underneath. On the screens
/// that extend their body behind the bar — which they must, or the glass has
/// nothing to refract — the page scrolled up through that strip and ran into
/// the clock and the battery with nothing in between.
///
/// So the margins are on three sides, not four: still a pane rather than the
/// background of the top strip, and what iOS does with its own bars.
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
      // No `primary: false` any more: the pane covers the status bar, so the
      // bar inside reserves it exactly as an ordinary AppBar does, which is
      // the default.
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

    // The vertical margin all goes below the pane, so the glass box is exactly
    // the height `primary: true` needs — status bar plus toolbar. Splitting it
    // top and bottom would leave the pane that much shorter than the bar
    // inside it.
    return Padding(
      padding: const EdgeInsets.only(
        left: _margin,
        right: _margin,
        bottom: _margin * 2,
      ),
      child: Glass(radius: PowerbillRadius.xl, child: bar),
    );
  }
}
