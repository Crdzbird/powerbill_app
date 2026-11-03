import 'package:app/models/day_shape.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The area under the curve, each interval filled in its own band's colour.
///
/// The line already says which band each hour is in, but only along a stroke
/// four points thick. Filled down to the axis, the cheap hours of the day are
/// a green field the eye finds before it has read the axis, and the evening
/// peak is a block it cannot miss.
///
/// It agrees with the line by construction. The band of an interval is worked
/// out from its own price with the same constants the stroke's gradient uses,
/// so the fill under an hour and the stroke along its top are always the same
/// band. The fill the old chart was removed for was a vertical ramp, which
/// painted green under red wherever the two disagreed.
///
/// Each band is lifted to a lighter shade of its own hue before it is thinned
/// out. The light ramp's peak and average are dark, maroon and a deep gold,
/// and a fifth of them came out mauve and khaki: the right hue at the wrong
/// value, reading as dirt rather than light. The interval covering now is
/// filled more strongly, which is where the chart glows.
///
/// Given a [window], that is what glows instead, and the rest of the day is
/// thinned: a spotlight on the hours a screen is recommending, in their own
/// colours, rather than a tint laid under a fill that hides it.
///
/// Horizontal, and measured from the first and last spot, because that is the
/// box fl_chart paints the area's shader into.
LinearGradient? bandColumns(
  BuildContext context, {
  required List<FlSpot> spots,
  required DayShape? shape,
  FlSpot? now,
  ({double from, double to})? window,
}) {
  if (shape == null || spots.length < 2) return null;
  final left = spots.first.x;
  final width = spots.last.x - left;
  if (width <= 0) return null;

  final prices = PricePositioning.of(context);
  final dark = Theme.of(context).brightness == Brightness.dark;
  final strength = dark ? 0.18 : 0.17;
  double at(double x) => ((x - left) / width).clamp(0.0, 1.0);
  Color lifted(Color colour) {
    final hsl = HSLColor.fromColor(colour);
    return hsl.withLightness(hsl.lightness.clamp(0.48, 1.0)).toColor();
  }

  final colours = <Color>[];
  final stops = <double>[];
  for (var i = 0; i + 1 < spots.length; i += 2) {
    final start = spots[i];
    final band = PriceBand.of(
      start.y,
      min: shape.min,
      max: shape.max,
      average: shape.average,
    );
    final lit = window == null
        ? (start == now ? 1.8 : 1.0)
        : (start.x >= window.from && start.x < window.to ? 2.2 : 0.45);
    final colour = lifted(prices(band)).withValues(alpha: strength * lit);
    colours.addAll([colour, colour]);
    stops.addAll([at(start.x), at(spots[i + 1].x)]);
  }
  return LinearGradient(colors: colours, stops: stops);
}
