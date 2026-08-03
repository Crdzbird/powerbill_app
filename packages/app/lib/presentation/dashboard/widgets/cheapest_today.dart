import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The cheapest hour of the day, which is the question behind the question.
///
/// Knowing this hour is expensive is only half an answer — the useful half is
/// when to do it instead. The cubit was already working this out for the
/// notifications and nothing on screen ever showed it.
class CheapestToday extends StatelessWidget {
  const CheapestToday({
    required this.amount,
    required this.period,
    super.key,
  });

  /// The pre-tax price of that hour.
  final Decimal amount;

  /// The publisher's label for it, verbatim.
  final String period;

  @override
  Widget build(BuildContext context) {
    final colour = PricePositioning.of(context).cheap;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: PowerbillSpacing.space6,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(PowerbillRadius.lg),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: PowerbillSpacing.space4,
            vertical: PowerbillSpacing.space3,
          ),
          child: Row(
            children: [
              Text(
                PriceBand.cheap.glyph,
                style: context.textTheme.labelLarge?.copyWith(color: colour),
                semanticsLabel: '',
              ),
              const SizedBox(width: PowerbillSpacing.space3),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.cheapestLabel,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(period, style: context.textTheme.bodyLarge),
                  ],
                ),
              ),
              TextAmountTax.amount(
                amount: amount,
                style: context.textTheme.titleSmall?.copyWith(
                  color: colour,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
