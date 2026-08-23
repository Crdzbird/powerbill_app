import 'package:app/presentation/dashboard/widget_builder/cheapest_today_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/day_chart_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/price_hero_builder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The dashboard for a screen with room to spare.
///
/// The price and the day it belongs to, side by side. The phone layouts put
/// the animation where the chart is here, because a phone has to choose; this
/// one does not, and a tablet showing the same three things at twice the size
/// is a phone layout that has been stretched rather than a tablet layout.
///
/// Measured by intrinsic height, like the other two. Nothing in here may be
/// sized by a flex factor on the vertical axis or built inside a
/// `LayoutBuilder`. `Expanded` here divides the horizontal axis, which
/// intrinsic height is not measured along, and the chart carries a fixed
/// height of its own.
class TabletDashboard extends StatelessWidget {
  const TabletDashboard({super.key});

  /// Tall enough to read a day's shape off, short enough to leave the price
  /// beside it the larger thing on the screen. The subject is still a number.
  static const double _chartHeight = 340;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: layout.margin),
      child: Row(
        children: [
          // Three to two rather than evenly. The subject of the screen is
          // still the price, and an even split left the cheapest-hour card
          // narrow enough that its figure had to scroll to be read. The chart
          // loses nothing by being the smaller half: it is read as a shape.
          const Expanded(
            flex: 3,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PriceHeroBuilder(),
                SizedBox(height: PowerbillSpacing.space6),
                CheapestTodayBuilder(),
              ],
            ),
          ),
          SizedBox(width: layout.gutter),
          const Expanded(
            flex: 2,
            child: DayChartBuilder(height: _chartHeight),
          ),
        ],
      ),
    );
  }
}
