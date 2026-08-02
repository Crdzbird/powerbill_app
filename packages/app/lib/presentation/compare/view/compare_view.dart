import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/l10n/l10n.dart';
import 'package:app/presentation/widgets/adaptive_scroll_view.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CompareView extends StatelessWidget {
  const CompareView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
                  comparison.isWholesale
                      ? context.l10n.wholesaleMarket
                      : context.l10n.regulatedTariff,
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
                children: [
                  // Expanded so three metrics share the width instead of
                  // claiming their intrinsic size and overflowing a 390pt
                  // phone.
                  Expanded(
                    child: _Metric(
                      label: context.l10n.cheapestLabel,
                      value: stats.min,
                      unit: comparison.unit,
                    ),
                  ),
                  Expanded(
                    child: _Metric(
                      label: context.l10n.averagePriceLabel,
                      value: stats.average,
                      unit: comparison.unit,
                      emphasised: true,
                    ),
                  ),
                  Expanded(
                    child: _Metric(
                      label: context.l10n.dearestLabel,
                      value: stats.max,
                      unit: comparison.unit,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    required this.unit,
    this.emphasised = false,
  });

  final String label;
  final Decimal? value;
  final String unit;
  final bool emphasised;

  @override
  Widget build(BuildContext context) {
    final isNegative = value != null && value! < Decimal.zero;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2,
      children: [
        Text(
          label,
          style: context.textTheme.labelSmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          // An em dash for "not published", never 0.00000.
          value.asPriceOr('—'),
          style:
              (emphasised
                      ? context.textTheme.titleMedium
                      : context.textTheme.bodyMedium)
                  ?.copyWith(
                    fontWeight: emphasised
                        ? FontWeight.w700
                        : FontWeight.w500,
                    // Negative wholesale prices are real information, so they
                    // are called out rather than clamped away.
                    color: isNegative ? context.colorScheme.tertiary : null,
                  ),
        ),
        Text(
          unit,
          style: context.textTheme.labelSmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _EmptyBody extends StatelessWidget {
  const _EmptyBody({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        spacing: 12,
        children: [
          Icon(
            Icons.inbox,
            size: 40,
            color: context.colorScheme.onSurfaceVariant,
          ),
          Text(
            message,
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

  final CompareError state;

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
              state.isUserError
                  ? context.l10n.badRequest
                  : context.l10n.somethingWentWrong,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium,
            ),
            FilledButton(
              onPressed: () => context.read<CompareCubit>().load(),
              child: Text(context.l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
