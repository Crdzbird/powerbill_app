import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A card-shaped placeholder, holding the room a real card is about to take.
///
/// It takes the card's own margin and its own children rather than a list of
/// line widths, because "matching the final layout" means matching what is
/// inside the card as well as its outline: a stack of three full-width lines
/// where the real card has a heading over a row of three figures puts
/// everything below it in the wrong place.
final class SkeletonCard extends StatelessWidget {
  const SkeletonCard({
    required this.children,
    this.margin = _margin,
    this.spacing = PowerbillSpacing.space3,
    super.key,
  });

  /// What stands in for the card's content.
  final List<Widget> children;

  /// Room around the card. The default is `PlatformCard`'s own.
  final EdgeInsetsGeometry margin;

  /// The gap between the card's own rows, which the card being stood in for
  /// sets and this has to match.
  final double spacing;

  static const EdgeInsetsGeometry _margin = EdgeInsets.fromLTRB(
    PowerbillSpacing.space4,
    PowerbillSpacing.space2,
    PowerbillSpacing.space4,
    PowerbillSpacing.space2,
  );

  @override
  Widget build(BuildContext context) => PlatformCard(
    margin: margin,
    child: Padding(
      padding: const EdgeInsets.all(PowerbillSpacing.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: spacing,
        children: children,
      ),
    ),
  );
}
