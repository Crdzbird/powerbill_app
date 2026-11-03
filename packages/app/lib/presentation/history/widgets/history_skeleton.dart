import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/history/widgets/month_grid_skeleton.dart';
import 'package:app/presentation/widgets/skeleton_card.dart';
import 'package:app/presentation/widgets/skeleton_line.dart';
import 'package:app/presentation/widgets/skeleton_row.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What History looks like before the month arrives.
///
/// The calendar is the screen, so the skeleton is a calendar, drawn with the
/// grid's own columns, spacing and cell proportion. It was a spinner, and
/// what replaced the spinner was the largest shape in the app.
final class HistorySkeleton extends StatelessWidget {
  const HistorySkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: SizedBox(
                  height: 48,
                  child: Center(
                    child: SkeletonBlock(width: 180, height: 22),
                  ),
                ),
              ),
              SkeletonLine(
                widthFactor: 0.8,
                height: 16,
                padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
              ),
              SkeletonCard(
                margin: EdgeInsets.fromLTRB(16, 4, 16, 12),
                spacing: PowerbillSpacing.space2,
                children: [
                  SkeletonRow(height: 56),
                  SkeletonLine(widthFactor: 0.45, height: 16),
                ],
              ),
            ],
          ).shimmer(context),
        ),
        const MonthGridSkeleton(),
        SliverToBoxAdapter(
          child: const SkeletonLine(
            height: 16,
            padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
          ).shimmer(context),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
