import 'package:app/presentation/dashboard/view/responsive/tablet_price_column.dart';
import 'package:app/presentation/dashboard/widget_builder/day_chart_builder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A tablet on its side: the price beside the day rather than above it.
///
/// The price takes the width it needs and the curve takes the rest. It used
/// to be a three to two split, which was right while the price column grew to
/// fill whatever it was given; now that it caps at
/// [PowerbillLayout.rowWidth] the same split left seventy points of nothing
/// on either side of it and squeezed the curve into a box taller than it is
/// wide, which is the shape a day read left to right least wants.
final class BesideDashboard extends StatelessWidget {
  const BesideDashboard({super.key});

  /// The chart's share of a viewport with less height to give. It spends none
  /// of that height on the price, which is beside the chart rather than above
  /// it, so it can take more of what there is.
  static const double _share = 0.62;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: context.layout.gutter,
      children: [
        const SizedBox(
          width: PowerbillLayout.rowWidth,
          child: TabletPriceColumn(gap: PowerbillSpacing.space6),
        ),
        Expanded(child: DayChartBuilder(height: context.height * _share)),
      ],
    );
  }
}
