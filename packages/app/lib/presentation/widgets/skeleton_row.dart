import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A row of equal blocks, for the places the real screen puts figures side by
/// side: the month's three summary metrics, a source card's cheapest, average
/// and priciest.
///
/// Equal because the real ones are `Expanded` and share the width equally. A
/// skeleton that stacked them instead would move everything below it.
final class SkeletonRow extends StatelessWidget {
  const SkeletonRow({this.cells = 3, this.height = 36, super.key});

  /// How many figures sit in the row.
  final int cells;

  /// How tall each one is.
  final double height;

  @override
  Widget build(BuildContext context) => Row(
    spacing: PowerbillSpacing.space2,
    children: [
      for (var cell = 0; cell < cells; cell++)
        Expanded(child: SkeletonBlock(height: height)),
    ],
  );
}
