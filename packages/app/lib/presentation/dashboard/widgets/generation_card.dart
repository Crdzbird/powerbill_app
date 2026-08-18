import 'package:app/presentation/dashboard/cubit/generation/generation_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// What kind of day this is: how much of it came from renewables, and what a
/// kilowatt-hour off the grid carries in CO2.
///
/// **A day, not an hour.** The publisher has no hourly series for this, so
/// this card cannot say which hour is greenest and does not try. Cheapest and
/// greenest was the original idea and it is not available: naming a greenest
/// hour would be inventing an answer nobody published.
class GenerationCard extends StatelessWidget {
  const GenerationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenerationCubit, GenerationMix?>(
      // Absent rather than empty when the day is not known. There is nothing
      // a reader could do about REData being down.
      builder: (bContext, mix) =>
          mix == null ? const SizedBox.shrink() : _Card(mix: mix),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.mix});

  final GenerationMix mix;

  @override
  Widget build(BuildContext context) {
    return PlatformCard(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Row(
              spacing: 8,
              children: [
                Icon(
                  Icons.eco,
                  size: 18,
                  color: context.colorScheme.onSurfaceVariant,
                ),
                Expanded(
                  child: Text(
                    context.l10n.generationTitle,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            // The publisher's own rendering of both figures, already a
            // percentage and already a gram count in the reader's language.
            Text(
              context.l10n.generationRenewable(mix.renewableShareLabel),
              style: context.textTheme.bodyMedium,
            ),
            Text(
              context.l10n.generationCarbon(mix.co2GramsPerKwhLabel),
              style: context.textTheme.bodyMedium,
            ),
            Text(
              context.l10n.generationDaily,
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
