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

  /// Outlined, not filled. A shimmer recolours every opaque pixel under it,
  /// so a filled card came out as one solid slab with its placeholder lines
  /// lost inside it, which is a block rather than the shape of a card.
  @override
  Widget build(BuildContext context) => Container(
    margin: margin,
    padding: const EdgeInsets.all(PowerbillSpacing.space4),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(PowerbillRadius.xl),
      border: Border.all(color: context.colorScheme.outlineVariant, width: 1.5),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: spacing,
      children: children,
    ),
  );
}
