import 'package:app/models/extensions/price_extension.dart';
import 'package:app/presentation/best_hours/cubit/best_hours_cubit.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/widgets/appliance_selector.dart';
import 'package:app/presentation/best_hours/widgets/best_window_card.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class BestHoursView extends StatelessWidget {
  const BestHoursView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Or the body stops at the pane and the glass frosts a blank strip.
      extendBodyBehindAppBar: GlassScope.isActiveIn(context),
      appBar: GlassAppBar(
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
          context.read<BestHoursCubit>().load(appliance: state.appliance),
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
              selected: state.appliance,
              onSelected: context.read<BestHoursCubit>().select,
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
                appliance: state.appliance,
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
                  appliance: state.appliance,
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
  const _AlternativeTile({required this.window, required this.appliance});

  final PriceWindow window;
  final Appliance appliance;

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
        context.l10n.estimatedCost(window.costFor(appliance.watts).asPrice),
        style: context.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _EmptyBody extends StatelessWidget {
  const _EmptyBody({required this.hasIntervals});

  /// Distinguishes "day too short for this load" from "no prices at all".
  final bool hasIntervals;

  @override
  Widget build(BuildContext context) {
    return SystemState.empty(
      icon: hasIntervals ? Icons.hourglass_empty : Icons.cloud_off,
      message: hasIntervals
          ? context.l10n.noWindowAvailable
          : context.l10n.noPricesYet,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
    );
  }
}

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.state});

  final BestHoursError state;

  @override
  Widget build(BuildContext context) {
    return SystemState(
      // A 400 is the caller's fault: branch on the code, never the message.
      message: state.isUserError
          ? context.l10n.badRequest
          : context.l10n.somethingWentWrong,
      onRetry: () => context.read<BestHoursCubit>().load(),
      retryLabel: context.l10n.retry,
    );
  }
}
