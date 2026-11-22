import 'package:app/models/extensions/clock_label.dart';
import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/extensions/whole_number.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The hours the car will actually be charging in.
///
/// Listed in time order rather than by price, because it is read as a night.
/// They do not have to touch, and usually do not: the cheapest four hours of a
/// Spanish night are rarely four in a row.
class ChargePlanList extends StatelessWidget {
  const ChargePlanList({required this.plan, super.key});

  final ChargePlan plan;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final slot in plan.slots)
          PlatformTile(
            leading: Icon(
              Icons.ev_station,
              color: context.colorScheme.onSurfaceVariant,
            ),
            title: Text(
              context.l10n.slotRange(
                slot.interval.localStartTime.clockIn(context),
                slot.interval.localEndTime.clockIn(context),
              ),
              style: context.textTheme.bodyLarge,
            ),
            subtitle: Text(
              // The minutes only when they are not the whole interval. Saying
              // "60 min" against every hour is noise; saying "20 min" against
              // the last one is the difference between the plan and a guess.
              slot.isPartial
                  ? '${context.l10n.chargeMinutes(
                          slot.minutes.wholeIn(context),
                        )}, '
                        '${context.l10n.costWithTaxExempt(
                          slot.interval.value.preciseIn(context),
                          TextAmountNoTax.defaultUnit,
                        )}'
                  : context.l10n.costWithTaxExempt(
                      slot.interval.value.preciseIn(context),
                      TextAmountNoTax.defaultUnit,
                    ),
              // Two lines, for the same reason as the alternatives on Best
              // hours: the estimate beside it takes its width first and the
              // qualifier is what a single line drops.
              maxLines: 2,
              style: context.textTheme.labelMedium,
            ),
            trailing: Text(
              context.l10n.estimatedCost(
                slot.costAt(plan.power).preciseIn(context),
              ),
              style: context.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
      ],
    );
  }
}
