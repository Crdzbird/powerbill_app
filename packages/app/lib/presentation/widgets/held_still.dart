import 'package:flutter/widgets.dart';

/// Holds the placeholders below it still when [still] is set.
///
/// A load that failed shows the same placeholders as one in progress, and a
/// sweep that never ends redraws the screen every frame for as long as it is
/// open. Held still, the placeholders dim instead, as they do under Reduce
/// Motion, and the screen stops drawing until something changes.
final class HeldStill extends StatelessWidget {
  /// Wraps [child], holding it still when [still] is set.
  const factory HeldStill({
    required bool still,
    required Widget child,
    Key? key,
  }) = HeldStill._;

  const HeldStill._({required this.still, required this.child, super.key});

  /// Whether the placeholders below should stop moving.
  final bool still;

  /// The placeholders.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!still) return child;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(disableAnimations: true),
      child: child,
    );
  }
}
