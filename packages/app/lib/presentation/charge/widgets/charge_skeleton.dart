import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/widgets/skeleton_card.dart';
import 'package:app/presentation/widgets/skeleton_line.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What Plan a charge looks like before the day's prices are in.
///
/// The form on the left and the plan it produces on the right, on the same
/// split the loaded body uses. Three fields, which is what the form has: the
/// energy, the charger's power and the deadline.
final class ChargeSkeleton extends StatelessWidget {
  const ChargeSkeleton({super.key});

  /// The height a `ChargeAmount` row comes out at: a label over a stepper.
  static const double _fieldHeight = 64;

  @override
  Widget build(BuildContext context) {
    return AdaptiveScrollView(
      maxContentWidth: SplitBody.capFor(context),
      slivers: [
        SliverToBoxAdapter(
          child: SplitBody(
            primary: [
              const SkeletonLine(
                widthFactor: 0.85,
                height: 20,
                padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: PowerbillSpacing.space3,
                  children: [
                    for (var field = 0; field < 3; field++)
                      const SkeletonBlock(
                        height: _fieldHeight,
                        radius: PowerbillRadius.md,
                      ),
                  ],
                ),
              ),
            ],
            secondary: const [
              SkeletonCard(
                children: [
                  SkeletonLine(widthFactor: 0.5, height: 18),
                  SkeletonLine(widthFactor: 0.9),
                  SkeletonLine(widthFactor: 0.6, height: 11),
                ],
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
          ).shimmer(context),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
