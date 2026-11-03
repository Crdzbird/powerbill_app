import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Today's range as a track, filled up to now and marked with a knob.
///
/// The list rows keep their thin `TrendPriceBar`: twenty-four of those down a
/// column want to recede. This is the one on the hero, and it was the same
/// four-point sliver, too faint to read as the scale it is labelled as. A
/// knob says "you are here" the way the marker on the chart does, and it
/// glows in the band so the two read as one thing.
///
/// The fill strengthens towards the knob rather than being one flat block:
/// the end that matters is the end at now.
///
/// Every piece is sized by its parent or fixed, and the box is a fixed
/// height, so it answers the dashboard's intrinsic-height measurement without
/// asking anything inside it.
final class DayScaleBar extends StatelessWidget {
  /// Draws the scale at [fraction] in [colour].
  const DayScaleBar({required this.fraction, required this.colour, super.key});

  /// Where now sits between the day's cheapest and dearest, 0 to 1.
  final double fraction;

  /// The current band's colour.
  final Color colour;

  static const double _track = 6;
  static const double _knob = 16;

  double get _safe => fraction.isNaN ? 0 : fraction.clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    final at = _safe;
    final rounded = BorderRadius.circular(PowerbillRadius.full);

    return SizedBox(
      height: _knob,
      child: Stack(
        children: [
          Positioned.fill(
            child: Center(
              child: Container(
                height: _track,
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainerHighest,
                  borderRadius: rounded,
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: at,
                child: Container(
                  height: _track,
                  decoration: BoxDecoration(
                    borderRadius: rounded,
                    gradient: LinearGradient(
                      colors: [colour.withValues(alpha: 0.25), colour],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: AlignmentDirectional(at * 2 - 1, 0),
            child: Container(
              width: _knob,
              height: _knob,
              decoration: BoxDecoration(
                color: colour,
                shape: BoxShape.circle,
                border: Border.all(
                  color: context.colorScheme.surface,
                  width: 3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: colour.withValues(alpha: 0.45),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
