import 'package:app/models/day_shape.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/models/powerbill_list_transformer.dart';
import 'package:app/presentation/day_trend/widgets/trend_chart_axes.dart';
import 'package:app/presentation/day_trend/widgets/trend_chart_chrome.dart';
import 'package:app/presentation/day_trend/widgets/trend_now_marker.dart';
import 'package:app/presentation/day_trend/widgets/trend_series.dart';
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

  /// How far the axis labels follow the reader's text size.
  static const double _maxAxisScale = 1.5;

  /// The chart's y-range, in `double` because fl_chart plots in one, and
  /// converted from the exact `Decimal` prices at this last step only: these
  /// are pixel bounds, not stored values.
  ///
  /// Nothing clamps at zero: the wholesale series goes below zero when
  /// Spanish solar output is high, and a floor would hide every negative
  /// hour. A flat day gives `minY == maxY`, a degenerate strip, so that range
  /// is padded too, and there is headroom either way.
  ({double min, double max}) get _yRange {
    final low = _powerbills.lowestAmount?.toDouble();
    final high = _powerbills.highestAmount?.toDouble();
    if (low == null || high == null) return (min: 0, max: 1);
    if (low == high) {
      final pad = low == 0 ? 0.01 : low.abs() * 0.1;
      return (min: low - pad, max: high + pad);
    }
    final headroom = (high - low) * 0.08;
    return (min: low - headroom, max: high + headroom);
  }

  @override
  Widget build(BuildContext context) {
    final yRange = _yRange;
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
                  extraLinesData: nowMarker(context, _current),
                  lineBarsData: [
                    priceSeries(
                      context,
                      spots: spots,
                      minY: yRange.min,
                      maxY: yRange.max,
                      shape: dayShapeOf(_powerbills),
                      now: nowSpot(_current),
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
