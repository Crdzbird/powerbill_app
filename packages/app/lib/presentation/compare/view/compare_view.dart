import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/compare/widgets/source_metric.dart';
import 'package:app/presentation/widgets/adaptive_scroll_view.dart';
import 'package:app/presentation/widgets/glass_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class CompareView extends StatelessWidget {
  const CompareView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Nothing to refract otherwise: the body would stop at the pane's
      // lower edge and the glass would frost a blank strip.
      extendBodyBehindAppBar: GlassScope.isActiveIn(context),
      appBar: GlassAppBar(
        centerTitle: true,
        title: Text(
          context.l10n.compareSources,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: BlocBuilder<CompareCubit, CompareState>(
        builder: (bContext, state) => switch (state) {
          CompareLoading() => const Center(
            child: CircularProgressIndicator.adaptive(),
          ),
          CompareError() => _ErrorBody(state: state),
          CompareLoaded() => _LoadedBody(state: state),
        },
      ),
    );
  }
}

class _LoadedBody extends StatelessWidget {
  const _LoadedBody({required this.state});

  final CompareLoaded state;

  @override
  Widget build(BuildContext context) {
    final comparisons = state.comparisons;

    return RefreshIndicator.adaptive(
      onRefresh: () =>
          context.read<CompareCubit>().load(localDate: state.localDate),
      child: AdaptiveScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                context.l10n.compareSourcesSubtitle,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          if (comparisons.isEmpty)
            SliverToBoxAdapter(
              child: _EmptyBody(message: context.l10n.noDataPublished),
            )
          else ...[
            SliverList.builder(
              itemCount: comparisons.length,
              itemBuilder: (listContext, index) =>
                  _SourceCard(comparison: comparisons[index]),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Text(
                  context.l10n.compareExplainer,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

class _SourceCard extends StatelessWidget {
  const _SourceCard({required this.comparison});

  final SourceComparison comparison;

  @override
  Widget build(BuildContext context) {
    final stats = comparison.stats;

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Text(
                    comparison.name,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (comparison.isDefault)
                  Chip(
                    label: Text(context.l10n.defaultSourceBadge),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            Row(
              spacing: 8,
              children: [
                Text(
                  // The server's translation when it has one. The local pair
                  // stays as the fallback rather than being deleted: the
                  // catalogue is a separate request that can fail, and a row
                  // saying nothing about which series it is would be worse
                  // than one saying it in a slightly older vocabulary.
                  comparison.kindLabel.isNotEmpty
                      ? comparison.kindLabel
                      : (comparison.isWholesale
                            ? context.l10n.wholesaleMarket
                            : context.l10n.regulatedTariff),
                  style: context.textTheme.labelMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                Text(
                  '·',
                  style: context.textTheme.labelMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                // Never "24" — the wholesale series publishes 96, and the
                // Spanish DST days have 23 and 25.
                Text(
                  context.l10n.intervalsPublished(stats.count),
                  style: context.textTheme.labelMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const Divider(height: 4),
            // Null aggregates mean the source published nothing. Rendering a
            // zero here would claim power was free that day.
            if (!stats.hasData)
              Text(
                context.l10n.noDataPublished,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                ),
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                // The labels carry their own unit now, so each value fills its
                // third — without a gap the columns run together and
                // `€/kWh0.34502` reads as one token.
                spacing: PowerbillSpacing.space2,
                children: [
                  // Expanded so three metrics share the width instead of
                  // claiming their intrinsic size and overflowing a 390pt
                  // phone.
                  Expanded(
                    child: SourceMetric(
                      label: context.l10n.cheapestLabel,
                      value: stats.min,
                      valueLabel: stats.minLabel,
                      unit: comparison.unit,
                    ),
                  ),
                  Expanded(
                    child: SourceMetric(
                      label: context.l10n.averagePriceLabel,
                      value: stats.average,
                      valueLabel: stats.averageLabel,
                      unit: comparison.unit,
                      emphasised: true,
                    ),
                  ),
                  Expanded(
                    child: SourceMetric(
                      label: context.l10n.dearestLabel,
                      value: stats.max,
                      valueLabel: stats.maxLabel,
                      unit: comparison.unit,
                    ),
                  ),
                ],
              ),
            // Once under the row, not three times inside it: the qualifier is
            // the same for all three and there is no width for it in a
            // 390pt column. The API renders only the pre-tax figure, so
            // saying nothing left the reader to guess which of the two the
            // dashboard's pair these match.
            if (stats.hasData)
              Text(
                context.l10n.pricesExcludeTax,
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

class _EmptyBody extends StatelessWidget {
  const _EmptyBody({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return SystemState.empty(
      icon: Icons.inbox,
      message: message,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
    );
  }
}

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.state});

  final CompareError state;

  @override
  Widget build(BuildContext context) {
    return SystemState(
      // A 400 is the caller's fault: branch on the code, never the message.
      message: state.isUserError
          ? context.l10n.badRequest
          : context.l10n.somethingWentWrong,
      onRetry: () => context.read<CompareCubit>().load(),
      retryLabel: context.l10n.retry,
    );
  }
}
