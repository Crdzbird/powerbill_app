import 'package:app/models/day_shape.dart';
import 'package:app/presentation/day_trend/widgets/trend_band_columns.dart';
import 'package:app/presentation/day_trend/widgets/trend_band_gradient.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The day's price line, filled by band and dotted at the points worth
/// finding.
///
/// ## The stroke and the fill say the same thing
///
/// The stroke carries the band ramp, which `bandGradient` aligns to the real
/// band boundaries, and the fill under each interval carries that interval's
/// band, see `bandColumns`. Both are worked out from the same price with the
/// same constants, so they cannot disagree.
///
/// The stroke's gradient is laid over the whole chart rather than the box
/// around the line. The ramp's stops are positions between the chart's
/// `minY` and `maxY`, and fl_chart's default box runs only from the lowest
/// spot to the highest, sixteen percent shorter, so every band boundary on
/// the line sat a little above the price it belonged to.
///
/// ## Three dots, not twenty-four
///
/// The cheapest hour and the dearest are the two things anyone opens this to
/// find, and [now] is where the reader is standing. The first two take the
/// ramp's colours because that is what they are about. [now] takes the
/// neutral foreground, ringed in its band at low strength, which is the halo
/// that marks the live hour without moving.
LineChartBarData priceSeries(
  BuildContext context, {
  required List<FlSpot> spots,
  required double minY,
  required double maxY,
  DayShape? shape,
  FlSpot? now,
  ({double from, double to})? window,
}) {
  final prices = PricePositioning.of(context);
  final cheapest = spots.isEmpty
      ? null
      : spots.reduce((a, b) => b.y < a.y ? b : a);
  final dearest = spots.isEmpty
      ? null
      : spots.reduce((a, b) => b.y > a.y ? b : a);
  final columns = bandColumns(
    context,
    spots: spots,
    shape: shape,
    now: now,
    window: window,
  );

  Color dotColour(FlSpot spot) {
    if (spot == now) return context.colorScheme.onSurface;
    if (spot == cheapest) return prices.cheap;
    return prices.top;
  }

  Color ringColour(FlSpot spot) {
    if (spot != now || shape == null) return context.colorScheme.surface;
    final band = PriceBand.of(
      spot.y,
      min: shape.min,
      max: shape.max,
      average: shape.average,
    );
    return prices(band).withValues(alpha: 0.35);
  }

  return LineChartBarData(
    spots: spots,
    barWidth: 4,
    isStrokeCapRound: true,
    isStrokeJoinRound: true,
    gradient: bandGradient(context, shape: shape, minY: minY, maxY: maxY),
    gradientArea: LineChartGradientArea.wholeChart,
    dotData: FlDotData(
      checkToShowDot: (spot, _) =>
          spot == cheapest || spot == dearest || spot == now,
      getDotPainter: (spot, _, _, _) => FlDotCirclePainter(
        radius: spot == now ? 5 : 4.5,
        color: dotColour(spot),
        strokeWidth: spot == now ? 7 : 2,
        strokeColor: ringColour(spot),
      ),
    ),
    belowBarData: BarAreaData(
      show: true,
      cutOffY: minY,
      applyCutOffY: true,
      gradient: columns,
      color: columns == null
          ? context.colorScheme.onSurface.withValues(alpha: 0.06)
          : null,
    ),
  );
}
