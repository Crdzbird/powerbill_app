import 'package:app/presentation/day_trend/widgets/trend_chart.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:material_ui/material_ui.dart';

/// The day the recommended slot sits in, with the slot lit.
///
/// "Start at 13:00" says when; this says why. The slot is a lit band across
/// the day's own curve, so the reader sees it sitting in the valley rather
/// than taking the screen's word for it, and sees how far up the evening
/// would have been.
///
/// Silent to a screen reader: the card already says the time and the cost in
/// words, and a chart announced as "chart" adds nothing to them.
final class WindowCurve extends StatelessWidget {
  /// Draws [day] with [window] lit.
  const WindowCurve({required this.day, required this.window, super.key});

  /// Every interval of the slot's day.
  final List<PowerbillEntity> day;

  /// The recommended slot.
  final PriceWindow window;

  static const double _height = 150;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        height: _height,
        child: IgnorePointer(
          child: LayoutBuilder(
            builder: (lContext, constraints) => TrendChart(
              powerbills: day,
              current: day.currentAt(DateTime.now()),
              width: constraints.maxWidth,
              height: _height,
              window: (
                from: window.intervals.first.fractionalStartHour,
                to: window.intervals.last.fractionalEndHour,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
