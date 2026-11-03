import 'package:app/presentation/dashboard/widget_builder/cheapest_today_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/day_chart_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/price_hero_builder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The dashboard stacked for a portrait phone.
///
/// The verdict, the price, the day it belongs to, and the cheapest hour of
/// that day. Four facts in the order they are asked for, and the day's curve
/// in the slot that used to hold an animated lightbulb.
///
/// Both phone layouts are measured by intrinsic height, see
/// `ResponsiveDashboard` for why, so nothing in here may be sized by a flex
/// factor or built inside a `LayoutBuilder`.
final class PortraitDashboard extends StatelessWidget {
  const PortraitDashboard({super.key});

  /// The chart's share of the viewport height, and the band it is held to.
  ///
  /// A share rather than a constant, because a 667-point phone and a
  /// 932-point one should not give the day the same number of pixels. The
  /// floor is where the time axis stops being readable; the ceiling stops the
  /// chart pushing the cheapest-hour card off a short screen.
  static const double _share = 0.34;
  static const double _shortest = 200;
  static const double _tallest = 360;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        const PriceHeroBuilder(),
        const SizedBox(height: PowerbillSpacing.space5),
        DayChartBuilder(
          height: (context.height * _share).clamp(_shortest, _tallest),
        ),
        const SizedBox(height: PowerbillSpacing.space4),
        const CheapestTodayBuilder(),
        const Spacer(),
      ],
    );
  }
}
