import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Where the reader is standing on the day they are looking at.
///
/// A time series you are living inside is close to useless without a
/// you-are-here mark. At 13:08 the chart drew twenty-four hours with nothing
/// to say which of them was happening, so finding the current price meant
/// counting across from the time axis, and the whole point of the curve is
/// that it should not need counting.
///
/// ## Why the interval and not the instant
///
/// The line sits at the middle of the interval that covers now, not at the
/// current minute. The curve is stepped because a tariff is: within an hour
/// there is one price and no movement to track, so a line that crept across
/// the step would imply a precision the data does not have. The dashboard also
/// only rebuilds when the current interval changes, which is exactly when this
/// moves.
///
/// Nothing is drawn for a day that does not contain now. Browsing back through
/// the calendar, [current] is null and a marker would be a claim about a day
/// that has already finished.
///
/// The label goes to whichever end of the line the curve is not at. Pinned to
/// the top, it sat on the curve every evening the current hour was the
/// day's peak, which is the hour people are most likely to be looking. It
/// sits beside the line rather than across it, and on the left when the
/// day's extreme at that end is dotted just to the right, so the word and
/// the dot never touch.
ExtraLinesData nowMarker(
  BuildContext context,
  PowerbillEntity? current, [
  ({double min, double max}) range = (min: 0, max: 1),
  List<FlSpot> spots = const [],
]) {
  if (current == null) return const ExtraLinesData();
  final high = current.value.toDouble() > (range.min + range.max) / 2;
  final x = (current.fractionalStartHour + current.fractionalEndHour) / 2;
  final crowded = spots.isNotEmpty && _crowds(spots, x, top: !high);

  return ExtraLinesData(
    verticalLines: [
      VerticalLine(
        x: x,
        color: context.colorScheme.onSurfaceVariant,
        strokeWidth: 1.5,
        dashArray: const [4, 4],
        label: VerticalLineLabel(
          show: true,
          alignment: Alignment(crowded ? -1 : 1, high ? 1 : -1),
          padding: crowded
              ? const EdgeInsets.only(right: 4)
              : const EdgeInsets.only(left: 4),
          labelResolver: (_) => context.l10n.nowLabel,
          style: context.textTheme.labelSmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ],
  );
}

/// Whether the day's dotted extreme at the label's end sits just right of
/// the line at [x], within the width of the word.
bool _crowds(List<FlSpot> spots, double x, {required bool top}) {
  final extreme = spots.reduce(
    (a, b) => (top ? b.y > a.y : b.y < a.y) ? b : a,
  );
  return extreme.x >= x && extreme.x - x < 3;
}

/// The point on the curve the current interval is drawn at, for the dot.
///
/// The step's leading corner rather than its middle: the curve only has
/// vertices where an interval starts and ends, and a dot painted between them
/// would sit off the line it is meant to be on.
FlSpot? nowSpot(PowerbillEntity? current) {
  if (current == null) return null;
  return FlSpot(current.fractionalStartHour, current.value.toDouble());
}
