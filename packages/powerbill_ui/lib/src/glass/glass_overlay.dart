import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/glass/glass_scope.dart';

/// Carries the glass scope across an overlay.
///
/// ## The problem this exists for
///
/// [GlassScope] is an inherited widget, so it is only visible to things built
/// beneath it. A route, a modal sheet and a snack bar are not built beneath it
/// — they are built in the navigator's overlay, which sits near the root, well
/// above wherever the app installed the scope. A `Glass` inside a sheet
/// therefore looks up, finds no scope, and renders solid no matter how the app
/// is configured. It fails quietly and identically to a user who simply has
/// the setting off, which is what makes it worth a named helper rather than a
/// comment.
///
/// `Theme` and `MediaQuery` do not have this problem, because `MaterialApp`
/// installs both above the navigator. Only the app's own scope is missing, so
/// only the app's own scope has to be carried.
///
/// ## Why this and not a resolved boolean
///
/// Passing the answer down works, but only answers for one surface. Carrying
/// the scope means everything inside the overlay — including whatever the
/// sheet's content builds — sees the same configuration it would have seen on
/// the page, and the accessibility guards keep applying rather than having
/// been evaluated once somewhere else.
///
/// A snack bar is the exception and deliberately does not use this: it has to
/// decide its own `backgroundColor` when the bar is constructed, which is
/// outside any builder this could wrap.
abstract final class GlassOverlay {
  /// Wraps [child] in a copy of the scope nearest to [context].
  ///
  /// Call it with a context from the page, not from inside the overlay, or
  /// there is nothing to copy. Returns [child] untouched when there is no
  /// scope to carry, so a caller does not have to special-case its absence.
  static Widget carry(BuildContext context, {required Widget child}) {
    final scope = GlassScope.maybeOf(context);
    if (scope == null) return child;

    return GlassScope(
      enabled: scope.enabled,
      reduceTransparency: scope.reduceTransparency,
      child: child,
    );
  }
}
