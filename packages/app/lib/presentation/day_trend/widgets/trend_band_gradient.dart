import 'package:app/models/day_shape.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The ramp the day's curve is drawn in, with its colour changes on the band
/// boundaries.
///
/// ## What the old ramp actually said
///
/// It spread green to red evenly over the chart's y extent, at fixed stops of
/// 0, 0.45, 0.72 and 1. Those are positions in the box, not prices. A band is
/// a distance from the day's average measured in the day's spread, and the
/// box is the day padded by eight percent at both ends, so the two only
/// agreed by coincidence. On a day with one expensive evening the curve went
/// amber through hours the rest of the app calls cheap.
///
/// Here the boundaries are computed from the same two constants `PriceBand`
/// bands with, so the colour at a point on the line is that price's band and
/// cannot drift from the glyph beside it in the list.
///
/// ## Why the stops are doubled
///
/// A pair of stops at the same position is a hard edge. Bands are buckets
/// with edges, not a continuum, and a gradient that blends across them paints
/// a colour that belongs to neither. It also reads as a step, which is what
/// the curve itself is.
LinearGradient bandGradient(
  BuildContext context, {
  required DayShape? shape,
  required double minY,
  required double maxY,
}) {
  final prices = PricePositioning.of(context);
  final spread = shape == null ? 0.0 : shape.max - shape.min;

  if (shape == null || spread <= 0 || maxY <= minY) {
    return LinearGradient(colors: [prices.average, prices.average]);
  }

  double at(double value) => ((value - minY) / (maxY - minY)).clamp(0.0, 1.0);
  final cheapTop = at(shape.average - PriceBand.averageBand * spread);
  final averageTop = at(shape.average + PriceBand.averageBand * spread);
  final aboveTop = at(shape.average + PriceBand.peakBand * spread);

  return LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [
      prices.cheap,
      prices.cheap,
      prices.average,
      prices.average,
      prices.above,
      prices.above,
      prices.top,
      prices.top,
    ],
    stops: [
      0,
      cheapTop,
      cheapTop,
      averageTop,
      averageTop,
      aboveTop,
      aboveTop,
      1,
    ],
  );
}
