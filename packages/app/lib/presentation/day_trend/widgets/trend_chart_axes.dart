import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/localized_clock.dart';
import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// How many horizontal gridlines the chart aims for.
///
/// fl_chart picks its own interval when you do not give it one, and on a
/// €0.06–€0.21 day it chose about sixteen: the labels collided into each other
/// at the top of the axis and were clipped at both ends. Five is enough to
/// read a price off the chart and few enough that they never touch.
const _targetHorizontalLines = 5;

/// Hours between labels on the time axis, by how wide the chart is.
///
/// Every four hours gives seven labels across a day, which lands on the times
/// people look for and fits a phone in portrait. It stops fitting as soon as
/// the chart is not the whole window: the dashboard's tablet layout gives it
/// under half, where "16:00" and "20:00" shared the same pixels.
///
/// The thresholds come from what is known to work rather than from label
/// arithmetic: a phone is 390 to 402 across and has always carried seven.
double _hoursBetweenLabels(double? width) {
  if (width == null || !width.isFinite || width >= 360) return 4;
  return width >= 260 ? 6 : 8;
}

/// The gap between horizontal gridlines for a range of [min] to [max].
///
/// Rounded up to a step people count in — 1, 2, 2.5 or 5 cents and their
/// powers — rather than whatever `span / 4` happens to be. An axis labelled
/// €0.0985 is arithmetically correct and useless, and the same number has to
/// serve both the gridlines and the labels or they drift apart: the lines end
/// up sitting between the prices instead of on them.
double horizontalInterval(double min, double max) {
  final span = (max - min).abs();
  if (span == 0) return 1;

  final rough = span / (_targetHorizontalLines - 1);
  var magnitude = 0.0001;
  while (magnitude < 1000) {
    for (final step in const [1.0, 2.0, 2.5, 5.0]) {
      final candidate = step * magnitude;
      if (candidate >= rough) return candidate;
    }
    magnitude *= 10;
  }
  return rough;
}

/// The gap between labels on the time axis, for a chart [width] points wide.
double verticalInterval([double? width]) => _hoursBetweenLabels(width);

/// Prices down the left edge, in the euro format of the language on screen,
/// as plain text with room for the widest. A scrolling marquee here could not
/// be read at a glance, and reading a value off the axis is the whole job.
AxisTitles priceAxis(BuildContext context, double min, double max) =>
    AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 56,
        // The same step the gridlines use, so every line carries a label and
        // every label sits on a line.
        interval: horizontalInterval(min, max),
        minIncluded: false,
        maxIncluded: false,
        getTitlesWidget: (value, meta) => SideTitleWidget(
          meta: meta,
          child: Text(
            context.l10n.cost(value),
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );

/// Times along the bottom, spaced for a chart [width] points wide.
AxisTitles timeAxis(BuildContext context, [double? width]) => AxisTitles(
  sideTitles: SideTitles(
    showTitles: true,
    reservedSize: 28,
    interval: verticalInterval(width),
    getTitlesWidget: (value, meta) => SideTitleWidget(
      meta: meta,
      child: Text(
        hourTick(value.toHour(), localeTagOf(context)),
        style: context.textTheme.labelSmall?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    ),
  ),
);
