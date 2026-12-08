import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/extensions/taxed_charge.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What the plan delivers and what it costs.
class ChargeSummary extends StatelessWidget {
  const ChargeSummary({required this.plan, super.key});

  final ChargePlan plan;

  @override
  Widget build(BuildContext context) {
    final average = plan.averageWithTax;

    return PlatformCard(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      color: context.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            Text(
              context.l10n.estimatedCost(plan.costWithTax.moneyIn(context)),
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: context.colorScheme.onPrimaryContainer,
              ),
            ),
            Text(
              // Rounded for reading. The last slot is charged for whole
              // minutes rounded up, so the plan usually delivers a hair more
              // than was asked for, and printed exactly that reached the
              // screen as "20.0033333333 kWh".
              context.l10n.chargeDelivers(plan.energy.quantityIn(context)),
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onPrimaryContainer,
              ),
            ),
            if (average != null)
              Text(
                context.l10n.chargeAverage(
                  average.roundedIn(context),
                  TextAmountNoTax.defaultUnit,
                ),
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.colorScheme.onPrimaryContainer,
                ),
              ),
            Text(
              context.l10n.pricesIncludeTax,
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onPrimaryContainer,
              ),
            ),
            // Said plainly. A plan that quietly delivered a third of what was
            // asked for and called itself done would be worse than one that
            // admits the deadline arrives first.
            if (plan.isShort && plan.target > Decimal.zero)
              Text(
                context.l10n.chargeShort(plan.shortfall.quantityIn(context)),
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.colorScheme.error,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
