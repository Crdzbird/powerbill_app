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
/// weight and a lightbulb, leaving the question anyone opens the app with —
/// *should I put the washing on* — to be worked out from twenty-four rows one
/// screen away. It already knew the answer; it just was not saying it.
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

  /// Where this hour sits within its day, and the same as 0 to 1 for the bar.
  final PriceBand band;
  final double position;

  @override
  Widget build(BuildContext context) {
    final colour = PricePositioning.of(context)(band);

    return Semantics(
      // One announcement, not four stops for one fact — see [spokenPrice].
      label: spokenPrice(context, amount, band),
      hint: context.l10n.bandHapticHint,
      excludeSemantics: true,
      onLongPress: () => _feel(context),
      child: GestureDetector(
        // Long press, not tap: a buzzing tap target would fire every time
        // someone touched the screen to scroll.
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
              // The string carries its own unit and "(incl. tax)", so at
              // display size it runs off a narrow phone in wordier locales.
              // Scaled rather than clipped: a price missing its last digits
              // is worse than a smaller one.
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
