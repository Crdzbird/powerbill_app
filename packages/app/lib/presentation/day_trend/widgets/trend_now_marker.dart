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
/// day's peak, which is the hour people are most likely to be looking.
ExtraLinesData nowMarker(
  BuildContext context,
  PowerbillEntity? current, [
  ({double min, double max}) range = (min: 0, max: 1),
]) {
  if (current == null) return const ExtraLinesData();
  final high = current.value.toDouble() > (range.min + range.max) / 2;

  return ExtraLinesData(
    verticalLines: [
      VerticalLine(
        x: (current.fractionalStartHour + current.fractionalEndHour) / 2,
        color: context.colorScheme.onSurfaceVariant,
        strokeWidth: 1.5,
        dashArray: const [4, 4],
        label: VerticalLineLabel(
          show: true,
          alignment: high ? Alignment.bottomCenter : Alignment.topCenter,
          padding: high
              ? const EdgeInsets.only(top: 4)
              : const EdgeInsets.only(bottom: 4),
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

/// The point on the curve the current interval is drawn at, for the dot.
///
/// The step's leading corner rather than its middle: the curve only has
/// vertices where an interval starts and ends, and a dot painted between them
/// would sit off the line it is meant to be on.
FlSpot? nowSpot(PowerbillEntity? current) {
  if (current == null) return null;
  return FlSpot(current.fractionalStartHour, current.value.toDouble());
}
