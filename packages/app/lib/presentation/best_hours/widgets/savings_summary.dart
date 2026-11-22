import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/presentation/best_hours/cubit/runs/runs_cubit.dart';
import 'package:app/presentation/best_hours/models/appliance_run.dart';
import 'package:app/presentation/best_hours/models/run_log.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What this month came to, once somebody has been recording runs.
///
/// Absent until there is something to say. A card reading "0 runs, 0.00 saved"
/// on a fresh install is an accusation, and it is also the least interesting
/// thing the screen could be showing.
class SavingsSummary extends StatelessWidget {
  const SavingsSummary({required this.today, super.key});

  /// The tariff day on screen, which decides which month is totalled. The
  /// publisher's day rather than the device's, like everything else here.
  final String today;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RunsCubit, List<ApplianceRun>>(
      builder: (bContext, runs) {
        final month = runs.inMonthOf(today);
        if (month.isEmpty) return const SizedBox.shrink();
        return _Card(runs: month.length, saved: month.saved, cost: month.cost);
      },
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.runs, required this.saved, required this.cost});

  final int runs;
  final Decimal saved;
  final Decimal cost;

  @override
  Widget build(BuildContext context) {
    return PlatformCard(
      margin: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            Text(
              context.l10n.thisMonthTitle,
              style: context.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              context.l10n.thisMonthRuns(runs),
              style: context.textTheme.bodyMedium,
            ),
            Text(
              context.l10n.thisMonthCost(cost.preciseIn(context)),
              style: context.textTheme.bodyMedium,
            ),
            // Only when there is one. A month of flat days genuinely saves
            // nothing, and saying "0.00 saved" reads as the app failing rather
            // than as the days being flat.
            if (saved > Decimal.zero)
              Text(
                context.l10n.thisMonthSaved(saved.preciseIn(context)),
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.colorScheme.primary,
                ),
              ),
            Text(
              context.l10n.thisMonthBasis,
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
