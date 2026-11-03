import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One line of a skeleton, inset the way the line it stands in for is.
///
/// The width is a fraction rather than a count of points, so the shape holds
/// at every screen width and a skeleton written against a phone does not
/// become a row of stubs on a tablet.
final class SkeletonLine extends StatelessWidget {
  const SkeletonLine({
    this.widthFactor = 1,
    this.height = 14,
    this.padding = EdgeInsets.zero,
    super.key,
  });

  /// How much of the room it is given this line takes.
  final double widthFactor;

  /// How tall. The default is a line of body text.
  final double height;

  /// The inset of the text this stands in for, so the two start in the same
  /// place.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Padding(
    padding: padding,
    child: FractionallySizedBox(
      alignment: AlignmentDirectional.centerStart,
      widthFactor: widthFactor,
      child: SkeletonBlock(height: height),
    ),
  );
}
