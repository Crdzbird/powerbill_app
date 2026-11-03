import 'package:app/presentation/dashboard/widget_builder/cheapest_today_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/day_chart_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/price_hero_builder.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The same content side by side, for a phone held sideways.
///
/// A landscape phone has width to spare and almost no height, so the price
/// and the day sit in two columns rather than stacked. Both halves are
/// `Expanded` so neither can push the other off screen.
final class LandscapeDashboard extends StatelessWidget {
  const LandscapeDashboard({super.key});

  /// The chart's share of a viewport that is short to begin with, and the
  /// band it is held to.
  ///
  /// More of the height than portrait gets, because this column spends none
  /// of it on the price, which is beside the chart rather than above it.
  static const double _share = 0.6;
  static const double _shortest = 150;
  static const double _tallest = 280;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: PowerbillSpacing.space4,
            children: [PriceHeroBuilder(), CheapestTodayBuilder()],
          ),
        ),
        Expanded(
          child: DayChartBuilder(
            height: (context.height * _share).clamp(_shortest, _tallest),
          ),
        ),
      ],
    );
  }
}
