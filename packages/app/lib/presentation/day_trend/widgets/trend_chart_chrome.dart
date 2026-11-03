import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The chart's gridlines.
///
/// Dashed and faint. A gridline is there to be measured against, not looked
/// at, and the area under the curve is drawn over it.
FlGridData trendGrid(BuildContext context, double interval) => FlGridData(
  drawVerticalLine: false,
  horizontalInterval: interval,
  getDrawingHorizontalLine: (value) => FlLine(
    color: context.colorScheme.outlineVariant.withValues(alpha: 0.5),
    strokeWidth: 1,
    dashArray: const [3, 5],
  ),
);

/// What a touch on the curve puts on screen.
LineTouchData trendTouch(BuildContext context) => LineTouchData(
  touchTooltipData: LineTouchTooltipData(
    getTooltipColor: (_) =>
        context.colorScheme.inverseSurface.withValues(alpha: 0.9),
    fitInsideHorizontally: true,
    fitInsideVertically: true,
  ),
);
