import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/adaptive/powerbill_context.dart';
import 'package:powerbill_ui/src/glass/glass_scope.dart';
import 'package:powerbill_ui/src/widgets/cupertino_toast.dart';
import 'package:powerbill_ui/src/widgets/glass_snack_bar.dart';

/// Saying something briefly, in each platform's own way of saying it.
///
/// ## Why this is not one widget with a branch
///
/// A snack bar is a Material component shown through a `ScaffoldMessenger`.
/// iOS has no equivalent and no messenger: transient messages there are an
/// overlay that rises, holds and fades, with no action slot, because anything
/// needing an answer is an alert or an action sheet instead. The two are shown
/// by different machinery, so the split is at the presenter rather than inside
/// a build method.
///
/// ## Captured now, shown later
///
/// Both paths need a decision taken while the caller is still mounted. The
/// glass scope is an inherited widget and neither the messenger's overlay nor
/// this one sits below it, so a resolve asked at paint time answers no on
/// every device. [PlatformSnackBar.of] takes that decision, and the handles,
/// at a point where the tree is still above; [show] can then be called after
/// an await, which is exactly what the callers do.
final class PlatformSnackBar {
  const PlatformSnackBar._({
    required this.glass,
    required this._apple,
    required this._messenger,
    required this._overlay,
  });

  /// Captures the decision and the handles, while [context] is still mounted.
  factory PlatformSnackBar.of(BuildContext context, {bool? glass}) =>
      PlatformSnackBar._(
        glass: GlassScope.resolve(context, glass: glass),
        apple: context.isApple,
        messenger: ScaffoldMessenger.maybeOf(context),
        overlay: Overlay.maybeOf(context, rootOverlay: true),
      );

  /// Whether the chrome material was resolved on.
  final bool glass;

  final bool _apple;
  final ScaffoldMessengerState? _messenger;
  final OverlayState? _overlay;

  /// Shows [content], replacing anything already up.
  ///
  /// Silent when there is nothing to show it in. A message is worth less than
  /// a crash, and a caller that has been popped off the tree by the time its
  /// await returns is the ordinary case rather than a bug.
  void show(Widget content, {Duration duration = const Duration(seconds: 4)}) {
    if (!_apple) {
      _messenger
        ?..hideCurrentSnackBar()
        ..showSnackBar(
          GlassSnackBar.resolved(
            glass: glass,
            content: content,
            duration: duration,
          ),
        );
      return;
    }

    final overlay = _overlay;
    if (overlay == null) return;
    _current?.remove();
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => CupertinoToast(
        content: content,
        glass: glass,
        duration: duration,
        onDone: () {
          if (_current == entry) _current = null;
          entry.remove();
        },
      ),
    );
    _current = entry;
    overlay.insert(entry);
  }

  /// The toast on screen, if any. One at a time: a second message stacked on
  /// the first is two things to read in the time allowed for one.
  static OverlayEntry? _current;
}
