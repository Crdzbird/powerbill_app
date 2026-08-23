import 'package:app/presentation/day_trend/widgets/trend_chart_pane.dart';
import 'package:app/presentation/day_trend/widgets/trend_columns.dart';
import 'package:app/presentation/day_trend/widgets/trend_sheet.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class DayTrendView extends StatelessWidget {
  const DayTrendView({super.key, this.localDate});

  /// The day on screen, or null for the current tariff day.
  final String? localDate;

  /// The bar's title: a day picked out of the calendar gets its own date,
  /// because otherwise every past day arrives under the dashboard's own
  /// heading and reads as today's prices shown again.
  String _title(BuildContext context) {
    final date = localDate?.asCalendarDate;
    if (date == null) return context.l10n.energyConsumptionForecast;
    return context.l10n.today(date);
  }

  /// Whether the chart and the list both fit without one covering the other.
  ///
  /// Width and height, for the same reason the dashboard needs both: the width
  /// class calls a landscape phone a tablet, and 390 points of height is not
  /// enough for a chart beside a list of twenty-four rows. The sheet is the
  /// better answer there and stays.
  bool _hasRoomForBoth(BuildContext context) =>
      context.breakpoint.usesNavigationRail && context.height >= 500;

  /// How tall the chart should be for the current orientation.
  ///
  /// Half the viewport is right in portrait. In landscape the viewport height
  /// roughly halves, and the draggable sheet already covers the bottom 15-35%
  /// of it, so the same fraction left the chart a couple of centimetres tall.
  /// Landscape gets a larger share and a floor.
  double _chartHeight(BuildContext context) {
    if (context.isPortrait) return context.height * 0.5;
    return (context.height * 0.75).clamp(240.0, context.height);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: CustomScrollView(
              slivers: [
                // The shared bar, not a hand-rolled one. This screen used to
                // build a Material `SliverAppBar` and paint its own glass into
                // `flexibleSpace`, which made it the one scrolling screen
                // showing a Material bar to an iOS user, and a second copy of
                // logic that would drift from the shared widget's.
                //
                // On iOS this is now a real `CupertinoSliverNavigationBar`
                // over the system's own material, which is what the shared
                // widget prefers to a blur the app painted to imitate one. On
                // Android nothing changes: glass is iOS-only, so every branch
                // that read `glass` here was already false there.
                PlatformSliverAppbar(
                  title: Text(
                    _title(context),
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  centerTitle: true,
                  stretch: true,
                ),
                if (_hasRoomForBoth(context))
                  // `hasScrollBody` is left at its default true: the list in
                  // the right column does its own scrolling, so this must not
                  // be measured by the intrinsic height of a thing that has
                  // none.
                  const SliverFillRemaining(child: TrendColumns())
                else
                  SliverToBoxAdapter(
                    child: TrendChartPane(height: _chartHeight(context)),
                  ),
              ],
            ),
          ),
          // The sheet is the phone's answer to one viewport and two things to
          // put in it. Where both fit side by side there is nothing for it to
          // do but cover half the chart.
          if (!_hasRoomForBoth(context)) const TrendSheet(),
        ],
      ),
    );
  }
}
