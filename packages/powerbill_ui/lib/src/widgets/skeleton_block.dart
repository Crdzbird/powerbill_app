import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/tokens/powerbill_radius.dart';

/// One grey block standing in for a line of text or a figure while it loads.
///
/// ## Why a skeleton rather than a spinner
///
/// A centred spinner tells the reader that something is happening and nothing
/// about what. Then the content arrives and the whole screen jumps from one
/// shape to a completely different one. A skeleton holds the shape the screen
/// is about to have, so the wait is shorter to read and the arrival is a fill
/// rather than a replacement.
///
/// It is deliberately a dumb box. The screens compose their own skeletons out
/// of these, because "matching the final layout" is something only the screen
/// knows, and a generic skeleton that guesses is the thing that jumps.
final class SkeletonBlock extends StatelessWidget {
  const SkeletonBlock({
    this.width,
    this.height = 14,
    this.radius = PowerbillRadius.sm,
    super.key,
  });

  /// How wide, or null to take whatever the parent offers.
  final double? width;

  /// How tall. The default is a line of body text.
  final double height;

  /// The corner radius.
  final double radius;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    height: height,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(radius),
      ),
    ),
  );
}
