import 'package:app/models/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// How far this hour sits between the cheapest and dearest of its day.
///
/// The list gave you twenty-four prices and left the comparing to you: to find
/// the cheap stretch you had to read every number and hold them all in your
/// head. The bar does that reading — the shape of the day is visible down the
/// column, and the chart above and the list below finally say the same thing
/// in the same way.
///
/// Length carries the value and colour only reinforces it, so the row survives
/// a greyscale screen and every colour-vision correction the app offers, the
/// same bargain the band glyph already makes.
class TrendPriceBar extends StatelessWidget {
  const TrendPriceBar({
    required this.fraction,
    required this.colour,
    super.key,
  });

  /// Position within the day's range, 0 at the cheapest hour and 1 at the
  /// dearest.
  final double fraction;

  /// The band colour for this hour.
  final Color colour;

  /// Thin enough to sit under a row without competing with it.
  static const double _height = 4;

  /// [fraction], guaranteed to be a number between 0 and 1.
  ///
  /// `clamp` passes NaN straight through, and a NaN width lays out to nothing
  /// without raising anything — a silently missing bar rather than a crash,
  /// which is the harder kind to notice.
  double get _safeFraction => fraction.isNaN ? 0 : fraction.clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: PowerbillSpacing.space6,
        end: PowerbillSpacing.space4,
        bottom: PowerbillSpacing.space2,
      ),
      child: ClipRRect(
        // Half the height, so both ends are round rather than clipped
        // square. Not a token: it follows from the height.
        borderRadius: BorderRadius.circular(_height / 2),
        // FractionallySizedBox rather than a LayoutBuilder, which cannot
        // answer an intrinsic-height query — and the dashboard measures its
        // whole body that way. Reusing this widget there with a LayoutBuilder
        // inside it made the screen render nothing at all.
        child: SizedBox(
          height: _height,
          child: Stack(
            children: [
              // The track, so a cheap hour still reads as a short bar in a
              // full-width slot rather than as a missing one.
              Positioned.fill(
                child: ColoredBox(
                  color: context.colorScheme.surfaceContainerHighest,
                ),
              ),
              FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                // A floor of a few percent, or the cheapest hour of every day
                // renders as nothing at all.
                widthFactor: 0.04 + _safeFraction * 0.96,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colour,
                    borderRadius: BorderRadius.circular(_height / 2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
