import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/models/powerbill_list_transformer.dart';
import 'package:app/presentation/widgets/marquee_text.dart';
import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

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
    return (min: low, max: high);
  }

  @override
  Widget build(BuildContext context) {
    final yRange = _yRange;
    return Container(
      width: _width ?? context.width,
      height: _height ?? context.height,
      margin: const EdgeInsets.only(top: 8, left: 8, right: 8),
      child:
          _shimmer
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
                  rangeAnnotations: RangeAnnotations(
                    verticalRangeAnnotations: [
                      VerticalRangeAnnotation(
                        x1: _powerbills.minTime(),
                        x2: _powerbills.maxTime(),
                        color: context.theme.colorScheme.surfaceContainer
                            .withAlpha(50),
                      ),
                    ],
                    horizontalRangeAnnotations: [
                      HorizontalRangeAnnotation(
                        y1: yRange.min,
                        y2: yRange.max,
                        color: context.theme.colorScheme.surfaceContainer
                            .withAlpha(50),
                      ),
                    ],
                  ),
                  minY: yRange.min,
                  maxY: yRange.max,
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor:
                          (touchedSpot) =>
                              context.theme.colorScheme.surface.withAlpha(150),
                      fitInsideHorizontally: true,
                      fitInsideVertically: true,
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: _powerbills.sortByStart().toFlSpots(),
                      barWidth: 5,
                      dotData: FlDotData(
                        getDotPainter:
                            (p0, p1, p2, p3) => FlDotCirclePainter(
                              color: '$p1'.toColor(),
                              strokeColor: '$p1'.toColor().withAlpha(150),
                            ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        cutOffY: yRange.min,
                        gradient: LinearGradient(
                          colors: context.l10n.powerbill.generateGradientColors(
                            3,
                          ),
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                      color: context.l10n.powerbill.toColor(),
                    ),
                  ],
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        minIncluded: false,
                        getTitlesWidget:
                            (value, meta) => SideTitleWidget(
                              meta: meta,
                              fitInside: SideTitleFitInsideData.fromTitleMeta(
                                meta,
                              ),
                              child: MarqueeText(
                                startPauseDuration: const Duration(seconds: 2),
                                child: Text(
                                  context.l10n.cost(value),
                                  style: context.textTheme.labelMedium,
                                ),
                              ),
                            ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget:
                            (value, meta) => SideTitleWidget(
                              meta: meta,
                              fitInside: SideTitleFitInsideData.fromTitleMeta(
                                meta,
                              ),
                              child: MarqueeText(
                                startPauseDuration: const Duration(seconds: 2),
                                child: Text(
                                  context.l10n.chartTime(value.toHour()),
                                  style: context.textTheme.labelMedium
                                      ?.copyWith(
                                        fontSize: context.l10n
                                            .chartTime(value.toHour())
                                            .calculateAdaptiveFontSize(
                                              availableWidth:
                                                  meta.sideTitles.interval ??
                                                  meta.sideTitles.reservedSize,
                                              maxFontSize: 13,
                                            ),
                                      ),
                                ),
                              ),
                            ),
                      ),
                    ),
                    rightTitles: const AxisTitles(),
                    topTitles: const AxisTitles(),
                  ),
                  borderData: FlBorderData(
                    show: true,
                    border: Border(
                      bottom: BorderSide(
                        color: context.theme.colorScheme.primary.withValues(
                          alpha: 0.2,
                        ),
                        width: 4,
                      ),
                      left: const BorderSide(color: Colors.transparent),
                      right: const BorderSide(color: Colors.transparent),
                      top: const BorderSide(color: Colors.transparent),
                    ),
                  ),
                ),
              ),
    );
  }
}
