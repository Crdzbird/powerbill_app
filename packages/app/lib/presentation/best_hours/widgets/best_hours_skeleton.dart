import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/best_hours/widgets/appliance_chips_skeleton.dart';
import 'package:app/presentation/widgets/skeleton_card.dart';
import 'package:app/presentation/widgets/skeleton_line.dart';
import 'package:app/presentation/widgets/skeleton_row.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What Best hours looks like before the day's windows are worked out.
///
/// Built on the same slivers as the loaded body, in the same order: the two
/// lines of introduction, the picker across the full width, then the split.
/// The chip row is the part worth holding exactly, because it is the first
/// thing a reader reaches for and it never changes size.
final class BestHoursSkeleton extends StatelessWidget {
  const BestHoursSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveScrollView(
      maxContentWidth: SplitBody.capFor(context),
      slivers: [
        SliverToBoxAdapter(
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SkeletonLine(
                widthFactor: 0.6,
                height: 20,
                padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
              ),
              SkeletonLine(
                widthFactor: 0.4,
                height: 16,
                padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
              ),
              ApplianceChipsSkeleton(),
              SizedBox(height: 16),
              SplitBody(
                primary: [
                  SkeletonCard(
                    margin: EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      SkeletonLine(widthFactor: 0.6, height: 32),
                      SkeletonLine(widthFactor: 0.45, height: 16),
                      SkeletonLine(height: 158),
                      SkeletonRow(cells: 2, height: 88),
                      SkeletonLine(height: 16),
                      SkeletonLine(widthFactor: 0.6, height: 48),
                    ],
                  ),
                ],
                secondary: [
                  SkeletonLine(
                    widthFactor: 0.45,
                    height: 18,
                    padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
                  ),
                  SkeletonLine(
                    widthFactor: 0.85,
                    padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
                  ),
                  SkeletonLine(
                    widthFactor: 0.85,
                    padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
                  ),
                ],
              ),
            ],
          ).shimmer(context),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
