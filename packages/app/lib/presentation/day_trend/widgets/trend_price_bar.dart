import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// How far this hour sits between the cheapest and dearest of its day.
///
/// The list gave you twenty-four prices and left the comparing to you. The
/// bar does that reading, so the shape of the day is visible down the column
/// and the chart above says the same thing in the same way.
///
/// Length carries the value and colour only reinforces it, so the row
/// survives a greyscale screen and every colour-vision correction the app
/// offers, the same bargain the band glyph already makes.
///
/// ## What the fill needs
///
/// A floor of a few percent, or the cheapest hour of every day renders as
/// nothing at all.
///
/// `FractionallySizedBox` rather than a `LayoutBuilder`, which cannot answer
/// an intrinsic-height query, and the dashboard measures its whole body that
/// way. Reusing this with a `LayoutBuilder` inside made the screen render
/// nothing at all.
///
/// An explicit `heightFactor` with it. Without one the filled box is a
/// non-positioned child of a loose `Stack`, so it is handed a height of zero
/// to four and a `DecoratedBox` with no child takes the smallest. The bar
/// drew its track and never its value, in the list as much as on the
/// dashboard, and the only test on it measured width.
final class TrendPriceBar extends StatelessWidget {
  const TrendPriceBar({
    required this.fraction,
    required this.colour,
    this.padding = rowPadding,
    super.key,
  });

  /// The inset a list row wants: indented to clear the row's glyph, and
  /// separated from the row below it. A parameter because the dashboard's
  /// scale is centred, where an asymmetric bar reads as a misalignment.
  static const EdgeInsetsGeometry rowPadding = EdgeInsetsDirectional.only(
    start: PowerbillSpacing.space6,
    end: PowerbillSpacing.space4,
    bottom: PowerbillSpacing.space2,
  );

  /// Position within the day's range, 0 at the cheapest hour and 1 at the
  /// dearest.
  final double fraction;

  /// The band colour for this hour.
  final Color colour;

  /// The space around the track.
  final EdgeInsetsGeometry padding;

  /// Thin enough to sit under a row without competing with it. The corner
  /// radius follows from it, so both ends are round rather than clipped
  /// square.
  static const double _height = 4;

  /// [fraction], guaranteed to be a number between 0 and 1.
  ///
  /// `clamp` passes NaN straight through, and a NaN width lays out to nothing
  /// without raising anything: a silently missing bar rather than a crash,
  /// which is the harder kind to notice.
  double get _safeFraction => fraction.isNaN ? 0 : fraction.clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_height / 2),
        child: SizedBox(
          height: _height,
          child: Stack(
            children: [
              Positioned.fill(
                child: ColoredBox(
                  color: context.colorScheme.surfaceContainerHighest,
                ),
              ),
              FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: 0.04 + _safeFraction * 0.96,
                heightFactor: 1,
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
