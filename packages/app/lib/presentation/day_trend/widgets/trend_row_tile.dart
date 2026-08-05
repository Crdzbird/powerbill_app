import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_tax.dart';
import 'package:app/presentation/dashboard/widgets/time_period.dart';
import 'package:app/presentation/widgets/platform_tile.dart';
import 'package:flutter/material.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The text half of a row: band glyph, the hour, and the two prices.
///
/// Split from `TrendRow` because the row is now that plus a bar, and the two
/// have nothing to say to each other beyond the colour they share.
class TrendRowTile extends StatelessWidget {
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
          // What you actually pay, first and in the band's colour. The
          // pre-tax figure is the one nobody is billed for, so it sits under
          // it and quieter rather than beside it and equal.
          TextAmountTax.amount(
            amount: bill.value,
            style: context.textTheme.labelMedium?.copyWith(
              color: colour,
              fontWeight: FontWeight.w700,
            ),
          ),
          TextAmountNoTax.amount(
            label: bill.amountLabel,
            amount: bill.value,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
