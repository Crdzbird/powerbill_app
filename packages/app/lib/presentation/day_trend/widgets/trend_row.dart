import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_tax.dart';
import 'package:app/presentation/dashboard/widgets/time_period.dart';
import 'package:app/presentation/widgets/platform_tile.dart';
import 'package:flutter/material.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One hour of the day, with how its price compares to the rest of it.
///
/// The band is the point of the row. A column of twenty-four numbers answers
/// "what does 14:00 cost" but not "when should I run the washing machine",
/// which is the question people open this screen with.
class TrendRow extends StatelessWidget {
  const TrendRow({required this.powerbill, required this.band, super.key});

  /// The same row with its content greyed out, so the list does not jump
  /// when the real prices arrive.
  const TrendRow.shimmer({super.key})
    : powerbill = null,
      band = PriceBand.average;

  /// Null renders the shimmer placeholder.
  final PowerbillEntity? powerbill;

  /// Where this hour sits within its own day.
  final PriceBand band;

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
          children: [TextAmountNoTax.shimmer(), TextAmountTax.shimmer()],
        ),
      ).shimmer(context);
    }

    final colour = PricePositioning.of(context)(band);

    return PlatformTile(
      // The glyph carries the meaning and the colour reinforces it, so the
      // row still reads on a greyscale screen and under every colour-vision
      // correction the app offers.
      leading: Text(
        band.glyph,
        style: context.textTheme.titleMedium?.copyWith(
          color: colour,
          fontWeight: FontWeight.w700,
        ),
        semanticsLabel: '',
      ),
      // The publisher's own label, rendered verbatim. No reformatting, so a
      // Madrid 12:00-13:00 tariff reads "12-13h" on a phone set to London or
      // New York too.
      title: TimePeriod.period(
        label: bill.displayRange,
        style: context.textTheme.labelSmall,
      ),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 5,
        children: [
          TextAmountNoTax.amount(
            amount: bill.value,
            style: context.textTheme.labelSmall?.copyWith(color: colour),
          ),
          TextAmountTax.amount(
            amount: bill.value,
            style: context.textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}
