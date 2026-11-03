import 'package:app/models/day_shape.dart';
import 'package:app/presentation/day_trend/widgets/trend_band_gradient.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The day's price line, dotted at the points worth finding.
///
/// ## What this used to look like
///
/// Every point carried a different colour, because the dot painter hashed the
/// stringified x-value into one, so a price chart came out as confetti with
/// twenty-four hues that meant nothing. The fill and the line were hashed the
/// same way, off a localised string.
///
/// The stroke carries the band ramp, which `bandGradient` aligns to the real
/// band boundaries, so the colour of the line where you are looking is that
/// price's band and needs no legend.
///
/// ## The fill says nothing, on purpose
///
/// It used to carry the same ramp, which put a second meaning on the same
/// pixels and let a red line sit over green fill wherever the two disagreed.
/// It is one neutral wash now, fading out downwards: depth, so the curve has
/// a floor, and nothing else. It is also faint enough to leave the gridlines
/// underneath it readable, which the coloured version was not.
///
/// ## Three dots, not twenty-four
///
/// The cheapest hour and the dearest are the two things anyone opens this to
/// find, and [now] is where the reader is standing. The first two are coloured
/// from the price ramp because that is what they are about. [now] is not: it
/// is a position, so it takes the neutral foreground.
LineChartBarData priceSeries(
  BuildContext context, {
  required List<FlSpot> spots,
  required double minY,
  required double maxY,
  DayShape? shape,
  FlSpot? now,
}) {
  final prices = PricePositioning.of(context);
  final cheapest = spots.isEmpty
      ? null
      : spots.reduce((a, b) => b.y < a.y ? b : a);
  final dearest = spots.isEmpty
      ? null
      : spots.reduce((a, b) => b.y > a.y ? b : a);

  Color dotColour(FlSpot spot) {
    if (spot == now) return context.colorScheme.onSurface;
    if (spot == cheapest) return prices.cheap;
    return prices.top;
  }

  return LineChartBarData(
    spots: spots,
    barWidth: 4,
    isStrokeCapRound: true,
    isStrokeJoinRound: true,
    gradient: bandGradient(context, shape: shape, minY: minY, maxY: maxY),
    dotData: FlDotData(
      checkToShowDot: (spot, _) =>
          spot == cheapest || spot == dearest || spot == now,
      getDotPainter: (spot, _, _, _) => FlDotCirclePainter(
        radius: spot == now ? 5 : 4.5,
        color: dotColour(spot),
        strokeWidth: 2,
        strokeColor: context.colorScheme.surface,
      ),
    ),
    belowBarData: BarAreaData(
      show: true,
      cutOffY: minY,
      applyCutOffY: true,
      gradient: LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [
          context.colorScheme.onSurface.withValues(alpha: 0),
          context.colorScheme.onSurface.withValues(alpha: 0.1),
        ],
      ),
    ),
  );
}
