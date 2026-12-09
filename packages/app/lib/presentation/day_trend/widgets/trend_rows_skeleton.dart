import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/day_trend/widgets/trend_row.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The day's list before there is a day to list: five rows under one sweep.
///
/// One shimmer for the group rather than one per row. Each shimmer runs its
/// own animation and composites its own layer, so five rows were five of both.
final class TrendRowsSkeleton extends StatelessWidget {
  /// The placeholder rows, as a sliver.
  const factory TrendRowsSkeleton({Key? key}) = TrendRowsSkeleton._;

  const TrendRowsSkeleton._({super.key});

  static const int _rows = 5;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: Column(
      children: [
        for (var row = 0; row < _rows; row++) ...[
          if (row > 0) PlatformDivider(indent: context.width * .05),
          const TrendRow.shimmer(),
        ],
      ],
    ).shimmer(context),
  );
}
