import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/models/extensions/widget_extension.dart';
import 'package:power_bill/models/powerbill_list_transformer.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';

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
    return SizedBox(
      width: _width ?? context.width,
      height: _height ?? context.height,
      child:
          _shimmer
              ? LineChart(
                LineChartData(minX: 0, maxX: 1, minY: 0, maxY: 1),
              ).shimmer(context)
              : LineChart(
                LineChartData(
                  minX: _powerbills.minTime(),
                  maxX: _powerbills.maxTime(),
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

                      isCurved: true,
                      isStrokeCapRound: true,
                      belowBarData: BarAreaData(
                        show: true,
                        applyCutOffY: true,
                        cutOffY: _powerbills.lowestAmount,

                        gradient: LinearGradient(
                          colors: context.l10n.powerbill.generateGradientColors(
                            4,
                          ),
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                      color: context.theme.colorScheme.tertiary.withAlpha(150),
                    ),
                  ],
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 45,
                        minIncluded: false,
                      ),
                    ),
                    rightTitles: const AxisTitles(),
                    topTitles: const AxisTitles(),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        minIncluded: false,
                        getTitlesWidget:
                            (value, meta) => SideTitleWidget(
                              meta: meta,
                              child: Text(
                                context.l10n.chartTime(value.toHour()),
                              ),
                            ),
                      ),
                    ),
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
