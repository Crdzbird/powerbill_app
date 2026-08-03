import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// An [AppBar] made of the app's chrome material.
///
/// A bar has to stop painting its own background before glass means anything —
/// an opaque layer leaves the blur nothing to show through. Material adds a
/// second one as content scrolls under: `surfaceTintColor` rises with
/// elevation and would sit between the blur and the title.
///
/// Not wrapped at all when the material is off, rather than wrapped in the
/// solid fallback. A bar on a platform or a setting that never had glass must
/// render exactly as it did before any of this existed.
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

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final frosted = GlassScope.isActiveIn(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bar = AppBar(
      title: title,
      actions: actions,
      leading: leading,
      centerTitle: centerTitle,
      backgroundColor: frosted ? Colors.transparent : null,
      surfaceTintColor: frosted ? Colors.transparent : null,
      elevation: frosted ? 0 : null,
      scrolledUnderElevation: frosted ? 0 : null,
      // AppBar picks the status-bar icon colour from its own background, and
      // a transparent one reads as dark, so it chose white icons and put them
      // on light glass where they vanished. The backdrop is whatever the
      // theme's surface is, so say so rather than let it be inferred from a
      // colour that is deliberately not there.
      systemOverlayStyle: frosted
          ? (isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          : null,
    );

    if (!frosted) return bar;
    // Square, because a bar spans the full width and rounded corners would
    // leave two slivers of background showing at the top of the screen.
    return Glass(radius: 0, child: bar);
  }
}

/// The same material behind a [SliverAppBar].
///
/// A sliver cannot be wrapped in an ordinary widget, so the glass goes in
/// `flexibleSpace` — behind the bar's own content, filling the same box.
/// Returns null when the material is off, which is what `flexibleSpace`
/// expects for "nothing here".
Widget? glassFlexibleSpace(BuildContext context) {
  if (!GlassScope.isActiveIn(context)) return null;
  return const Glass(radius: 0, child: SizedBox.expand());
}
