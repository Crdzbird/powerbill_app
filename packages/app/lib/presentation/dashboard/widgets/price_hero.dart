import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/widgets/price_verdict.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What power costs right now, and whether that is good.
///
/// The dashboard used to answer only the first half. It showed two prices at
/// the same weight and a lightbulb, which left the one question anyone opens
/// the app with — *should I put the washing on* — for the user to work out by
/// tapping through to the forecast and reading twenty-four rows.
///
/// The app already knew the answer. The band, the day's range and the position
/// within it were all being computed one screen away.
class PriceHero extends StatelessWidget {
  const PriceHero({
    required this.amount,
    required this.period,
    required this.band,
    required this.position,
    super.key,
  });

  /// The pre-tax price. Tax is applied exactly by [TextAmountTax].
  final Decimal amount;

  /// The publisher's own label for the interval, rendered verbatim.
  final String period;

  /// Where this hour sits within its day.
  final PriceBand band;

  /// The same, as 0 to 1, for the bar.
  final double position;

  @override
  Widget build(BuildContext context) {
    final colour = PricePositioning.of(context)(band);

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: PowerbillSpacing.space6,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${context.l10n.nowLabel} · $period',
            style: context.textTheme.labelMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: PowerbillSpacing.space2),
          // What you are billed, at the size of the thing the screen is for.
          // The string carries its own unit and "(incl. tax)", so at display
          // size it runs past the edge on a narrow phone and in the wordier
          // locales. Scaled down to fit rather than clipped: a price with its
          // last digits missing is worse than a slightly smaller one.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: TextAmountTax.amount(
              amount: amount,
              style: context.textTheme.displaySmall?.copyWith(
                color: colour,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          TextAmountNoTax.amount(
            amount: amount,
            style: context.textTheme.labelMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: PowerbillSpacing.space4),
          PriceVerdict(band: band, colour: colour, position: position),
        ],
      ),
    );
  }
}
