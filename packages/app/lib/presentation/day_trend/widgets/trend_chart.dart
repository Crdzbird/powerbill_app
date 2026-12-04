import 'package:app/models/day_shape.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/models/powerbill_list_transformer.dart';
import 'package:app/presentation/day_trend/widgets/trend_chart_axes.dart';
import 'package:app/presentation/day_trend/widgets/trend_chart_chrome.dart';
import 'package:app/presentation/day_trend/widgets/trend_now_marker.dart';
import 'package:app/presentation/day_trend/widgets/trend_series.dart';
import 'package:app/presentation/day_trend/widgets/trend_y_range.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The day's price curve.
///
/// Stepped rather than smoothed: each interval contributes two points at the
/// same price, so the line holds flat for an hour and then jumps, which is
/// what a tariff does. A spline through the midpoints would draw prices that
/// were never published. The stroke and dots live in `trend_series.dart`,
/// the ramp's boundaries in `trend_band_gradient.dart`, the now marker in
/// `trend_now_marker.dart`.
///
/// The axis labels stop growing partway up the accessibility sizes: they are
/// tick marks on a graphic, the axis reserves a fixed strip for them, and at
/// four times the size they were clipped and taking half the width from the
/// curve they label.
final class TrendChart extends StatelessWidget {
  const TrendChart({
    super.key,
    this._powerbills = const [],
    this._current,
    this._width,
    this._height,
    this._shimmer = false,
    this._window,
  });

  factory TrendChart.shimmer({double? width, double? height}) =>
      TrendChart(shimmer: true, width: width, height: height);

  final List<PowerbillEntity> _powerbills;

  /// The interval covering right now, or null when this day does not contain
  /// it. Only the marker reads it.
  final PowerbillEntity? _current;
  final double? _width;
  final double? _height;
  final bool _shimmer;

  /// A span of the day to light up, in fractional hours, for a screen that is
  /// recommending it.
  final ({double from, double to})? _window;

  /// How far the axis labels follow the reader's text size.
  static const double _maxAxisScale = 1.5;

  @override
  Widget build(BuildContext context) {
    final yRange = trendYRange(_powerbills);
    final width = _width ?? context.width;
    final spots = _powerbills.sortByStart().toFlSpots();

    return Container(
      width: width,
      height: _height ?? context.height,
      margin: const EdgeInsetsDirectional.fromSTEB(8, 8, 16, 8),
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: _maxAxisScale,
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
                  gridData: trendGrid(
                    context,
                    horizontalInterval(yRange.min, yRange.max),
                  ),
                  lineTouchData: trendTouch(context),
                  extraLinesData: nowMarker(context, _current, yRange, spots),
                  lineBarsData: [
                    priceSeries(
                      context,
                      spots: spots,
                      minY: yRange.min,
                      maxY: yRange.max,
                      shape: dayShapeOf(_powerbills),
                      now: nowSpot(_current),
                      window: _window,
                    ),
                  ],
                  titlesData: FlTitlesData(
                    leftTitles: priceAxis(context, yRange.min, yRange.max),
                    bottomTitles: timeAxis(context, width),
                    rightTitles: const AxisTitles(),
                    topTitles: const AxisTitles(),
                  ),
                  borderData: FlBorderData(show: false),
                ),
              ),
      ),
    );
  }
}
