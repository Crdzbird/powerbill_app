import 'package:app/presentation/dashboard/view/responsive/tablet_price_column.dart';
import 'package:app/presentation/dashboard/widget_builder/day_chart_builder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A tablet held upright: the price above, the day below it, the day the
/// full width.
///
/// A tall screen wants the day under the price rather than beside it. Two
/// columns of a 820 point screen leave the chart about 260 points wide
/// against 340 tall, so a curve that is read left to right ends up squeezed
/// into a portrait box.
final class StackedDashboard extends StatelessWidget {
  const StackedDashboard({super.key});

  /// The chart's share of the viewport height.
  ///
  /// Well over half. At 0.46 the price, the cheapest hour and the curve came
  /// to about four fifths of an iPad's height, and because the column centres
  /// in what is left the remainder arrived as two hundred points of nothing
  /// under the navigation bar.
  static const double _share = 0.56;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: PowerbillSpacing.space8,
      children: [
        const TabletPriceColumn(),
        DayChartBuilder(height: context.height * _share),
      ],
    );
  }
}
