import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/models/powerbill_list_transformer.dart';
import 'package:app/presentation/day_trend/widgets/trend_chart_axes.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The day's price curve.
///
/// ## What this used to look like
///
/// Every point carried a different colour, because the dot painter hashed the
/// stringified x-value into one — so a price chart came out as confetti, with
/// twenty-four hues that meant nothing. The fill and the line were hashed the
/// same way, off a localised string. Colour on a chart should carry meaning or
/// stay out of the way; this did neither.
///
/// Now the stroke carries the price ramp — green along the cheap hours, red
/// through the peak — so the most prominent thing on the chart says what band
/// you are looking at without a legend. Two dots are drawn, the cheapest hour
/// and the dearest, which are the two things anyone opens this to find.
class TrendChart extends StatelessWidget {
  const TrendChart({
    super.key,
    List<PowerbillEntity> powerbills = const [],
    double? width,
    double? height,
    bool shimmer = false,
  }) : _powerbills = powerbills,
       _width = width,
       _height = height,
       _shimmer = shimmer;

  factory TrendChart.shimmer({double? width, double? height}) =>
      TrendChart(shimmer: true, width: width, height: height);

  final List<PowerbillEntity> _powerbills;
  final double? _width;
  final double? _height;
  final bool _shimmer;

  /// The chart's y-range, in `double` because that is what fl_chart plots in.
  ///
  /// Converted from the exact `Decimal` prices at this last step only — these
  /// are pixel bounds, not stored values.
  ///
  /// Nothing here clamps at zero. The wholesale series regularly goes below
  /// zero when Spanish solar output is high, and a floor of 0 would flatten
  /// every negative hour onto the axis and hide real information.
  ///
  /// A flat day (every interval identical) would otherwise give `minY == maxY`
  /// and render as a degenerate strip, so the range is padded.
  ({double min, double max}) get _yRange {
    final low = _powerbills.lowestAmount?.toDouble();
    final high = _powerbills.highestAmount?.toDouble();
    if (low == null || high == null) return (min: 0, max: 1);
    if (low == high) {
      final pad = low == 0 ? 0.01 : low.abs() * 0.1;
      return (min: low - pad, max: high + pad);
    }
    // A little headroom, so the peak is not welded to the top edge.
    final headroom = (high - low) * 0.08;
    return (min: low - headroom, max: high + headroom);
  }

  @override
  Widget build(BuildContext context) {
    final yRange = _yRange;
    final spots = _powerbills.sortByStart().toFlSpots();
    final prices = PricePositioning.of(context);

    return Container(
      width: _width ?? context.width,
      height: _height ?? context.height,
      margin: const EdgeInsetsDirectional.fromSTEB(8, 8, 16, 8),
      child: _shimmer
          ? LineChart(
              LineChartData(minX: 0, maxX: 1, minY: 0, maxY: 1),
            ).shimmer(context)
          : LineChart(
              transformationConfig: const FlTransformationConfig(
                scaleAxis: FlScaleAxis.free,
                trackpadScrollCausesScale: true,
              ),
              LineChartData(
                minX: _powerbills.minTime(),
                maxX: _powerbills.maxTime(),
                minY: yRange.min,
                maxY: yRange.max,
                gridData: FlGridData(
                  drawVerticalLine: false,
                  horizontalInterval: horizontalInterval(
                    yRange.min,
                    yRange.max,
                  ),
                  // Dashed and faint. A gridline is there to be measured
                  // against, not looked at.
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: context.colorScheme.outlineVariant.withValues(
                      alpha: 0.5,
                    ),
                    strokeWidth: 1,
                    dashArray: const [3, 5],
                  ),
                ),
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipColor: (_) =>
                        context.colorScheme.inverseSurface.withValues(
                          alpha: 0.9,
                        ),
                    fitInsideHorizontally: true,
                    fitInsideVertically: true,
                  ),
                ),
                lineBarsData: [_series(context, prices, spots, yRange.min)],
                titlesData: FlTitlesData(
                  leftTitles: priceAxis(context, yRange.min, yRange.max),
                  bottomTitles: timeAxis(context),
                  rightTitles: const AxisTitles(),
                  topTitles: const AxisTitles(),
                ),
                borderData: FlBorderData(show: false),
              ),
            ),
    );
  }

  LineChartBarData _series(
    BuildContext context,
    PricePositioning prices,
    List<FlSpot> spots,
    double baseline,
  ) {
    final cheapest = spots.isEmpty
        ? null
        : spots.reduce((a, b) => b.y < a.y ? b : a);
    final dearest = spots.isEmpty
        ? null
        : spots.reduce((a, b) => b.y > a.y ? b : a);

    return LineChartBarData(
      spots: spots,
      barWidth: 4,
      isStrokeCapRound: true,
      isStrokeJoinRound: true,
      // The stroke carries the ramp, so the line's colour where you are
      // looking tells you the price band without a legend or a lookup: green
      // along the cheap hours, red through the peak. A single flat colour
      // spent the most prominent thing on the chart saying nothing.
      gradient: LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [prices.cheap, prices.average, prices.above, prices.top],
        stops: const [0.0, 0.45, 0.72, 1.0],
      ),
      dotData: FlDotData(
        // Twenty-four dots is noise. Two is information.
        checkToShowDot: (spot, _) => spot == cheapest || spot == dearest,
        getDotPainter: (spot, _, _, _) => FlDotCirclePainter(
          radius: 4.5,
          // The same palette the rows below the chart band their prices with,
          // so the cheapest hour is one colour in both places — and it passes
          // through the colour-vision setting along with everything else.
          color: spot == cheapest ? prices.cheap : prices.top,
          strokeWidth: 2,
          strokeColor: context.colorScheme.surface,
        ),
      ),
      belowBarData: BarAreaData(
        show: true,
        cutOffY: baseline,
        applyCutOffY: true,
        // The same ramp underneath, faint at the bottom so the fill reads as
        // depth rather than as a second chart.
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            prices.cheap.withValues(alpha: 0.04),
            prices.average.withValues(alpha: 0.12),
            prices.above.withValues(alpha: 0.18),
            prices.top.withValues(alpha: 0.26),
          ],
          stops: const [0.0, 0.45, 0.72, 1.0],
        ),
      ),
    );
  }
}
