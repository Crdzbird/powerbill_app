import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/adaptive/powerbill_context.dart';

/// The affirmative button, in each platform's own idea of one.
///
/// ## Why not `PlatformElevatedButton`
///
/// That one renders `ElevatedButton` on Material, and the call sites this
/// replaces were all `FilledButton`. Elevated and filled are different roles
/// in Material 3: filled is the highest-emphasis button on a surface, elevated
/// is a raised neutral one. Reaching for `PlatformElevatedButton` to adapt
/// iOS would have quietly restyled every one of these on Android, which is a
/// design change wearing a refactor's clothes.
///
/// So this keeps `FilledButton` exactly where it was and only changes what
/// iOS gets: `CupertinoButton.filled`, which is the same role on that
/// platform, tinted rather than raised.
///
/// The consent sheets are why this matters more than it looks. Their two
/// buttons are deliberately balanced so neither reads as the obvious answer,
/// and swapping one of them for a different Material role would have tilted a
/// prompt whose whole design is that it does not tilt.
class PlatformFilledButton extends StatelessWidget {
  /// Creates the button.
  const PlatformFilledButton({
    required this.child,
    this.onPressed,
    super.key,
  });

  /// The label.
  final Widget child;

  /// Null disables it, on both platforms.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    if (!context.isApple) {
      return FilledButton(onPressed: onPressed, child: child);
    }
    // `sizeStyle` left at its default: these sit in sheets and footers where
    // the tap target should stay the full iOS minimum rather than shrink to
    // the label.
    return CupertinoButton.filled(onPressed: onPressed, child: child);
  }
}
