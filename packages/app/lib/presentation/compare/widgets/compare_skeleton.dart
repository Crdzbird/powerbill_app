import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/widgets/skeleton_card.dart';
import 'package:app/presentation/widgets/skeleton_line.dart';
import 'package:app/presentation/widgets/skeleton_row.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What Compare looks like before its series arrive.
///
/// The same scroll view, the same cap and the same split as the loaded body,
/// so the placeholder cards land where the real ones will rather than near
/// them. A skeleton that merely looks busy is a spinner with extra steps: the
/// point is that nothing moves when the content replaces it.
final class CompareSkeleton extends StatelessWidget {
  const CompareSkeleton({super.key});

  /// Two: the regulated tariff and the wholesale market, which is what the
  /// screen is a comparison of.
  static const int _sources = 2;

  @override
  Widget build(BuildContext context) {
    return AdaptiveScrollView(
      maxContentWidth: SplitBody.capFor(context),
      slivers: [
        SliverToBoxAdapter(
          child: SplitBody(
            primary: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    SkeletonLine(widthFactor: 0.75, height: 20),
                    SkeletonLine(widthFactor: 0.45, height: 16),
                  ],
                ),
              ),
              for (var source = 0; source < _sources; source++)
                const SkeletonCard(
                  spacing: 10,
                  children: [
                    SkeletonLine(widthFactor: 0.55, height: 20),
                    SkeletonLine(widthFactor: 0.4, height: 16),
                    SkeletonLine(height: 18),
                    SkeletonRow(height: 37),
                  ],
                ),
              const SkeletonLine(
                widthFactor: 0.9,
                height: 48,
                padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
              ),
            ],
            secondary: const [
              SkeletonCard(
                children: [
                  SkeletonLine(widthFactor: 0.5, height: 18),
                  SkeletonRow(cells: 2),
                ],
              ),
              SkeletonCard(
                children: [
                  SkeletonLine(widthFactor: 0.45, height: 18),
                  SkeletonLine(widthFactor: 0.95, height: 11),
                  SkeletonLine(widthFactor: 0.35),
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
