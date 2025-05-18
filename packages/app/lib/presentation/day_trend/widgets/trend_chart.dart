import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/models/extensions/widget_extension.dart';
import 'package:power_bill/models/powerbill_list_transformer.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/widgets/marquee_text.dart';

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

  @override
  Widget build(BuildContext context) {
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
                        y1: _powerbills.lowestAmount,
                        y2: _powerbills.highestAmount,
                        color: context.theme.colorScheme.surfaceContainer
                            .withAlpha(50),
                      ),
                    ],
                  ),

                  minY: _powerbills.lowestAmount,
                  maxY: _powerbills.highestAmount,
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
                        cutOffY: _powerbills.lowestAmount,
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
