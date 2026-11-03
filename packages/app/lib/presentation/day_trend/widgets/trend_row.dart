import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/dashboard/widgets/time_period.dart';
import 'package:app/presentation/day_trend/widgets/trend_figure.dart';
import 'package:app/presentation/day_trend/widgets/trend_price_bar.dart';
import 'package:app/presentation/day_trend/widgets/trend_row_tile.dart';
import 'package:decimal/decimal.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One hour of the day, with how its price compares to the rest of it.
///
/// The band is the point of the row. A column of twenty-four numbers answers
/// "what does 14:00 cost" but not "when should I run the washing machine",
/// which is the question people open this screen with.
final class TrendRow extends StatelessWidget {
  const TrendRow({
    required this.powerbill,
    required this.band,
    this.fraction = 0.5,
    super.key,
  });

  /// The same row with its content greyed out, so the list does not jump
  /// when the real prices arrive.
  const TrendRow.shimmer({super.key})
    : powerbill = null,
      band = PriceBand.average,
      fraction = 0.5;

  /// Null renders the shimmer placeholder.
  final PowerbillEntity? powerbill;

  /// Where this hour sits within its own day.
  final PriceBand band;

  /// The same position as a fraction, 0 at the day's cheapest hour and 1 at
  /// its dearest, for the bar under the row.
  final double fraction;

  @override
  Widget build(BuildContext context) {
    final bill = powerbill;
    if (bill == null) {
      return PlatformTile(
        title: TimePeriod.shimmer(),
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 5,
          children: [
            TrendFigure(
              price: Decimal.zero,
              style: context.textTheme.labelMedium,
            ),
            TrendFigure(
              price: Decimal.zero,
              style: context.textTheme.labelSmall,
            ),
          ],
        ),
      ).shimmer(context);
    }

    final colour = PricePositioning.of(context)(band);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TrendRowTile(bill: bill, band: band, colour: colour),
        TrendPriceBar(fraction: fraction, colour: colour),
      ],
    );
  }
}
