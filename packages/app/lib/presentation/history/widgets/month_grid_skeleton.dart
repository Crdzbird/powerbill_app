import 'package:app/models/extensions/widget_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The month grid's own shape, before there is a month to put in it.
///
/// A sliver, like `MonthGrid`, with the same seven columns, the same four
/// points of spacing, the same 0.85 cell proportion and the same twelve point
/// inset, so the cells arrive exactly where the placeholders were. One sweep
/// over the whole grid rather than one per cell, which was 36 animations.
final class MonthGridSkeleton extends StatelessWidget {
  const MonthGridSkeleton({super.key});

  /// Five rows of seven. Every month fits in six and most in five, and the
  /// legend below moves less if the guess is short than if it is long.
  static const int _rows = 5;
  static const int _columns = 7;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
        child: Column(
          spacing: 4,
          children: [
            Row(
              spacing: 4,
              children: [
                for (var day = 0; day < _columns; day++)
                  const Expanded(child: SkeletonBlock(height: 16)),
              ],
            ),
            GridView.count(
              crossAxisCount: _columns,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              childAspectRatio: 0.85,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (var cell = 0; cell < _columns * _rows; cell++)
                  const SkeletonBlock(
                    height: double.infinity,
                    radius: PowerbillRadius.md,
                  ),
              ],
            ),
          ],
        ),
      ).shimmer(context),
    );
  }
}
