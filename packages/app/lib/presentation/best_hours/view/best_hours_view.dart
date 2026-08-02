import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/presentation/best_hours/cubit/best_hours_cubit.dart';
import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:app/presentation/best_hours/widgets/appliance_selector.dart';
import 'package:app/presentation/best_hours/widgets/best_window_card.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:app/presentation/l10n/l10n.dart';
import 'package:app/presentation/widgets/adaptive_scroll_view.dart';
import 'package:app/presentation/widgets/platform_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

class BestHoursView extends StatelessWidget {
  const BestHoursView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          context.l10n.bestHours,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: BlocBuilder<BestHoursCubit, BestHoursState>(
        builder: (bContext, state) => switch (state) {
          BestHoursLoading() => const Center(
            child: CircularProgressIndicator.adaptive(),
          ),
          BestHoursError() => _ErrorBody(state: state),
          BestHoursLoaded() => _LoadedBody(state: state),
        },
      ),
    );
  }
}

class _LoadedBody extends StatelessWidget {
  const _LoadedBody({required this.state});

  final BestHoursLoaded state;

  @override
  Widget build(BuildContext context) {
    final best = state.best;

    return RefreshIndicator.adaptive(
      onRefresh: () =>
          context.read<BestHoursCubit>().load(preset: state.preset),
      child: AdaptiveScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Text(
                context.l10n.bestHoursSubtitle,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: ApplianceSelector(
              selected: state.preset,
              onSelected: context.read<BestHoursCubit>().selectPreset,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          if (best == null)
            SliverToBoxAdapter(
              child: _EmptyBody(hasIntervals: state.intervals.isNotEmpty),
            )
          else ...[
            SliverToBoxAdapter(
              child: BestWindowCard(
                window: best,
                preset: state.preset,
                saving: state.saving,
                showTomorrowBadge:
                    state.spansTomorrow &&
                    best.localDate != state.intervals.first.localDate,
              ),
            ),
            if (state.alternatives.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                  child: Text(
                    context.l10n.otherGoodSlots,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              SliverList.builder(
                itemCount: state.alternatives.length,
                itemBuilder: (listContext, index) => _AlternativeTile(
                  window: state.alternatives[index],
                  preset: state.preset,
                ),
              ),
            ],
          ],
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

class _AlternativeTile extends StatelessWidget {
  const _AlternativeTile({required this.window, required this.preset});

  final PriceWindow window;
  final AppliancePreset preset;

  @override
  Widget build(BuildContext context) {
    return PlatformTile(
      leading: Icon(
        Icons.schedule,
        color: context.colorScheme.onSurfaceVariant,
      ),
      title: Text(
        context.l10n.slotRange(window.startLabel, window.endLabel),
        style: context.textTheme.bodyLarge,
      ),
      subtitle: Text(
        '${formatSpan(context, window.span)}  ·  '
        '${context.l10n.costWithTaxExempt(
          window.averagePrice.asPrice,
          TextAmountNoTax.defaultUnit,
        )}',
        style: context.textTheme.labelMedium,
      ),
      trailing: Text(
        context.l10n.estimatedCost(window.costFor(preset.watts).asPrice),
        style: context.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _EmptyBody extends StatelessWidget {
  const _EmptyBody({required this.hasIntervals});

  /// Distinguishes "the day is too short for this load" from "we have no
  /// prices at all" — different problems, different advice.
  final bool hasIntervals;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        spacing: 12,
        children: [
          Icon(
            hasIntervals ? Icons.hourglass_empty : Icons.cloud_off,
            size: 40,
            color: context.colorScheme.onSurfaceVariant,
          ),
          Text(
            hasIntervals
                ? context.l10n.noWindowAvailable
                : context.l10n.noPricesYet,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.state});

  final BestHoursError state;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            Icon(
              Icons.error_outline,
              size: 40,
              color: context.colorScheme.error,
            ),
            Text(
              // Branch on the code, never the message: a 400 is the caller's
              // fault and must read as a user error, not as a crash.
              state.isUserError
                  ? context.l10n.badRequest
                  : context.l10n.somethingWentWrong,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium,
            ),
            FilledButton(
              onPressed: () => context.read<BestHoursCubit>().load(),
              child: Text(context.l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
