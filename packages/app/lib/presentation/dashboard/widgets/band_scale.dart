import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/presentation/dashboard/widgets/band_scale_end.dart';
import 'package:app/presentation/dashboard/widgets/day_scale_bar.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Where this hour sits in today's range, against the two ends of it.
///
/// ## Why the ends are labelled
///
/// The bar was doing the most interesting work on the dashboard and doing it
/// unlabelled: a grey pill with a coloured length and nothing to say what the
/// length was a fraction of. Half full of what? A reader could tell the hour
/// was mid-range only by already knowing the day, which is the thing the bar
/// exists to tell them.
///
/// With the cheapest and dearest prices of the day written at the ends it is
/// a scale, and the end of the fill is the marker on it. That answers what
/// the band word cannot: "Low" at the very bottom of the day and "Low" at the
/// top of its band are worth telling apart.
///
/// Length carries the value and colour only reinforces it, so this survives a
/// greyscale screen and every colour-vision correction, the same bargain the
/// band glyph makes.
///
/// ## The ends scale down rather than push the bar off
///
/// At three times the text size two six-character prices and a bar no longer
/// fit a phone, and the row overflowed. They are labels on a graphic rather
/// than text to be read, so they shrink with it: the same trade the band word
/// above makes, and for the same reason, that a number missing digits is
/// worse than a smaller one.
final class BandScale extends StatelessWidget {
  /// Creates the scale.
  const BandScale({
    required this.position,
    required this.colour,
    required this.low,
    required this.high,
    super.key,
  });

  /// Where the current hour sits between [low] and [high], as 0 to 1.
  final double position;

  /// The current band's colour, resolved once by the parent.
  final Color colour;

  /// The cheapest and dearest prices of the day, taxed and exact.
  final Decimal low;
  final Decimal high;

  /// The bar's share of the row against one for each end. The ends are loose
  /// flexes, so an equal share left the bar a third of the row and the rest
  /// of it empty past the right-hand label.
  static const int _barFlex = 6;

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme.labelMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    return Semantics(
      label: context.l10n.a11yDayRange(
        low.roundedIn(context),
        high.roundedIn(context),
      ),
      excludeSemantics: true,
      child: Row(
        spacing: PowerbillSpacing.space2,
        children: [
          BandScaleEnd(label: low.roundedIn(context), style: style),
          Expanded(
            flex: _barFlex,
            child: DayScaleBar(fraction: position, colour: colour),
          ),
          BandScaleEnd(label: high.roundedIn(context), style: style),
        ],
      ),
    );
  }
}
