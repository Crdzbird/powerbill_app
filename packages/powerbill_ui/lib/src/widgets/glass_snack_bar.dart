import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/glass/glass.dart';
import 'package:powerbill_ui/src/glass/glass_scope.dart';
import 'package:powerbill_ui/src/tokens/powerbill_spacing.dart';

/// A snack bar made of the chrome material.
///
/// ## Why the decision is taken here and not inside the bar
///
/// [GlassScope] is an inherited widget, and a snack bar is not built where it
/// is asked for — it is built later, in the navigator's overlay, which sits
/// *above* the scope rather than below it. A `GlassScope.resolve` written
/// inside the bar's own builder would therefore find no scope and quietly
/// answer no, every time, on every device. So the question is asked at the
/// call site, where the scope is genuinely in the tree, and only the answer
/// travels.
///
/// The same is true of anything else shown through an overlay. If a dialog is
/// ever added here, it needs this treatment and not a `resolve` at the point
/// of painting.
abstract final class GlassSnackBar {
  /// Resolves the material against [context] and builds the bar.
  ///
  /// Call this while the calling widget is still mounted — before any await —
  /// for the reason in the class docs.
  static SnackBar of(
    BuildContext context, {
    required Widget content,
    bool? glass,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
  }) => resolved(
    glass: GlassScope.resolve(context, glass: glass),
    content: content,
    action: action,
    duration: duration,
  );

  /// Builds the bar from an already-taken decision.
  ///
  /// For callers that resolved earlier and cannot hold a context by the time
  /// they have something to say — an async path that has already awaited.
  static SnackBar resolved({
    required bool glass,
    required Widget content,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
  }) {
    if (!glass) {
      return SnackBar(content: content, action: action, duration: duration);
    }

    return SnackBar(
      // The bar stops painting its own surface, or there is nothing for the
      // blur to show through — the same bargain the navigation bar makes.
      backgroundColor: Colors.transparent,
      elevation: 0,
      // Floating, because an edge-to-edge bar has no margin beside it to
      // refract and no corner to catch the light, which is the shape that
      // makes this material look like nothing happened.
      behavior: SnackBarBehavior.floating,
      padding: EdgeInsets.zero,
      action: action,
      duration: duration,
      content: Glass(
        padding: const EdgeInsets.symmetric(
          horizontal: PowerbillSpacing.space4,
          vertical: PowerbillSpacing.space3,
        ),
        // A default snack bar writes in `onInverseSurface`, which is meant for
        // the dark slab it normally paints. Over glass that slab is gone and
        // the tint follows the surface instead, so the text has to come back
        // to `onSurface` or it is pale on pale. Read in a Builder because this
        // resolves in the overlay, against the theme actually in force there.
        child: Builder(
          builder: (bContext) => DefaultTextStyle(
            style: Theme.of(bContext).textTheme.bodyMedium!.copyWith(
              color: Theme.of(bContext).colorScheme.onSurface,
            ),
            child: content,
          ),
        ),
      ),
    );
  }
}
