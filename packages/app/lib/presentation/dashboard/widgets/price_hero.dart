import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/widgets/band_haptics.dart';
import 'package:app/presentation/dashboard/widgets/price_spoken.dart';
import 'package:app/presentation/dashboard/widgets/price_verdict.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What power costs right now, and whether that is good.
///
/// The dashboard used to answer only the first half: two prices at the same
/// weight and a lightbulb, leaving *should I put the washing on* to be worked
/// out from twenty-four rows one screen away.
class PriceHero extends StatelessWidget {
  const PriceHero({
    required this.amount,
    required this.amountLabel,
    required this.period,
    required this.band,
    required this.position,
    super.key,
  });

  /// The pre-tax price, and the API's rendering of it. Tax is applied to the
  /// first by [TextAmountTax]; the second is shown verbatim, or empty.
  final Decimal amount;
  final String amountLabel;

  /// The publisher's own label for the interval, rendered verbatim.
  final String period;

  /// Where this hour sits within its day, and the same as 0 to 1 for the bar.
  final PriceBand band;
  final double position;

  @override
  Widget build(BuildContext context) {
    final colour = PricePositioning.of(context)(band);

    return Semantics(
      label: spokenPrice(context, amount, band),
      hint: context.l10n.bandHapticHint,
      excludeSemantics: true,
      onLongPress: () => _feel(context),
      child: GestureDetector(
        // Long press: a buzzing tap target would fire on every scroll touch.
        onLongPress: () => _feel(context),
        child: Padding(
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
              // The string carries its own unit and "(incl. tax)", so it runs
              // off a narrow phone in wordier locales. Scaled, not clipped:
              // a price missing digits is worse than a smaller one.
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
                label: amountLabel,
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: PowerbillSpacing.space4),
              PriceVerdict(band: band, colour: colour, position: position),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _feel(BuildContext context) => BandHaptics.play(
    band: band,
    l10n: context.l10n,
    messenger: ScaffoldMessenger.maybeOf(context),
  );
}
