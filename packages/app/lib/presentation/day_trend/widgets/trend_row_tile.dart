import 'package:app/models/extensions/period_range.dart';
import 'package:app/presentation/dashboard/widgets/time_period.dart';
import 'package:app/presentation/day_trend/widgets/trend_row_prices.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The text half of a row: band glyph, the hour, and the two prices.
///
/// Split from `TrendRow` because the row is now that plus a bar, and the two
/// have nothing to say to each other beyond the colour they share.
///
/// The figures carry no unit and no tax qualifier. `TrendHeader` says both
/// once, above the columns they belong to, and the row underneath is numbers.
///
/// The glyph carries the band and the colour reinforces it, so the row still
/// reads on a greyscale screen and under every colour-vision correction the
/// app offers. The hour is the publisher's own label rendered verbatim, so a
/// Madrid 12:00-13:00 tariff reads "12-13h" on a phone set to London too.
///
/// ## Why this is a Row and not a tile
///
/// It was a `PlatformTile`, which lays its trailing widget out at whatever
/// width that widget asks for and asserts when the answer is wider than the
/// tile. Two five-decimal figures at four times the text size are wider than
/// a phone, so at the accessibility sizes the whole list threw instead of
/// rendering. Nothing in the row is tappable, so the tile was buying padding
/// and a minimum height; a Row buys those too and bounds both halves.
final class TrendRowTile extends StatelessWidget {
  /// Creates the tile.
  const TrendRowTile({
    required this.bill,
    required this.band,
    required this.colour,
    super.key,
  });

  /// The hour being priced.
  final PowerbillEntity bill;

  /// Where it sits within its day.
  final PriceBand band;

  /// The band's colour, resolved once by the parent.
  final Color colour;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: PowerbillSpacing.space4,
        vertical: PowerbillSpacing.space3,
      ),
      child: Row(
        spacing: PowerbillSpacing.space3,
        children: [
          Text(
            band.glyph,
            style: context.textTheme.titleMedium?.copyWith(
              color: colour,
              fontWeight: FontWeight.w700,
            ),
            semanticsLabel: '',
          ),
          Expanded(
            flex: 2,
            child: TimePeriod.period(
              label: bill.rangeIn(context),
              style: context.textTheme.labelSmall,
            ),
          ),
          Expanded(
            flex: 3,
            child: TrendRowPrices(bill: bill, colour: colour),
          ),
        ],
      ),
    );
  }
}
