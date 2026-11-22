import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/models/extensions/whole_number.dart';
import 'package:app/presentation/compare/models/tariff_verdict.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The answer itself, once there is enough cached to give one.
class TariffVerdictAnswer extends StatelessWidget {
  const TariffVerdictAnswer({required this.verdict, super.key});

  final TariffVerdict verdict;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final gap = verdict.difference.abs().preciseIn(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(
          verdict.isTooClose
              ? l10n.yourTariffLevel
              : verdict.contractIsDearer
              ? l10n.yourTariffDearer(gap)
              : l10n.yourTariffCheaper(gap),
          style: context.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          l10n.yourTariffAverages(
            verdict.contract.preciseIn(context),
            verdict.market.preciseIn(context),
          ),
          style: context.textTheme.bodyMedium,
        ),
        // Said every time, not tucked into an about screen. The comparison
        // assumes the same use in every hour, which is nobody's real profile,
        // and a number presented without that reads as a bill.
        Text(
          l10n.yourTariffBasis(verdict.days.wholeIn(context)),
          style: context.textTheme.labelSmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
