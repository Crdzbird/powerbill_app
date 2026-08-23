import 'package:app/presentation/dashboard/widget_builder/cheapest_today_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/day_chart_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/price_hero_builder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The dashboard for a screen with room to spare.
///
/// The price and the day it belongs to, together. The phone layouts put the
/// animation where the chart is here, because a phone has to choose; this one
/// does not, and a tablet showing the same three things at twice the size is a
/// phone layout that has been stretched rather than a tablet layout.
///
/// ## Why this is not simply two columns
///
/// It was, and on a portrait iPad it looked wrong. Two columns of a 820 point
/// screen leave the chart about 260 points wide against 340 tall, so a curve
/// that is read left to right was squeezed into a portrait box, and the pair
/// of them floated in the middle of a 1180 point screen with a third of it
/// empty above and below.
///
/// A tall screen wants the day under the price and a wide one wants it
/// alongside. So the split here is by orientation, and the chart is sized from
/// the viewport rather than from a constant, which is what stops it looking
/// lost on a screen far taller than the one it was picked on.
class TabletDashboard extends StatelessWidget {
  const TabletDashboard({super.key});

  /// The chart's share of the viewport height, stacked and side by side.
  ///
  /// Portrait can afford close to half, under a price that needs about a
  /// fifth. Landscape has less height and spends none of it on the price,
  /// which is beside the chart rather than above it.
  static const double _stackedShare = 0.46;
  static const double _besideShare = 0.62;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.layout.margin),
      child: context.isPortrait ? const _Stacked() : const _Beside(),
    );
  }
}

/// Price above, the day below it, both the full width.
class _Stacked extends StatelessWidget {
  const _Stacked();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const PriceHeroBuilder(),
        const SizedBox(height: PowerbillSpacing.space5),
        const CheapestTodayBuilder(),
        const SizedBox(height: PowerbillSpacing.space8),
        DayChartBuilder(
          height: context.height * TabletDashboard._stackedShare,
        ),
      ],
    );
  }
}

/// Price beside the day, for a screen wider than it is tall.
class _Beside extends StatelessWidget {
  const _Beside();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Three to two rather than evenly. The subject is still the price, and
        // an even split left the cheapest-hour card narrow enough that its
        // figure had to scroll to be read.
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
        SizedBox(width: context.layout.gutter),
        Expanded(
          flex: 2,
          child: DayChartBuilder(
            height: context.height * TabletDashboard._besideShare,
          ),
        ),
      ],
    );
  }
}
