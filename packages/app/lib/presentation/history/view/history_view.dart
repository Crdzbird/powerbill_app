import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/price_extension.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:app/presentation/history/cubit/history_cubit.dart';
import 'package:app/presentation/history/widgets/month_grid.dart';
import 'package:app/presentation/l10n/l10n.dart';
import 'package:app/presentation/router/powerbill_screen_enum.dart';
import 'package:app/presentation/widgets/adaptive_scroll_view.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          context.l10n.history,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: BlocBuilder<HistoryCubit, HistoryState>(
        builder: (bContext, state) => switch (state) {
          HistoryLoading() => const Center(
            child: CircularProgressIndicator.adaptive(),
          ),
          HistoryError() => _ErrorBody(state: state),
          HistoryLoaded() => _LoadedBody(state: state),
        },
      ),
    );
  }
}

class _LoadedBody extends StatelessWidget {
  const _LoadedBody({required this.state});

  final HistoryLoaded state;

  @override
  Widget build(BuildContext context) {
    return AdaptiveScrollView(
      slivers: [
        SliverToBoxAdapter(child: _MonthHeader(state: state)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              context.l10n.historySubtitle,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
        if (!state.hasData)
          SliverToBoxAdapter(
            child: _EmptyBody(message: context.l10n.noHistoryForMonth),
          )
        else ...[
          SliverToBoxAdapter(child: _MonthSummary(state: state)),
          MonthGrid(
            state: state,
            onDaySelected: (localDate) => context.push(
              PowerbillScreenEnum.dashboardDayTrend.path,
              extra: {'localDate': localDate},
            ),
          ),
          const SliverToBoxAdapter(child: _Legend()),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({required this.state});

  final HistoryLoaded state;

  @override
  Widget build(BuildContext context) {
    // Month and year in the active locale. A calendar month has no timezone.
    final label = DateFormat.yMMMM(
      context.locale.toLanguageTag(),
    ).format(DateTime.utc(state.year, state.month));

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            tooltip: context.l10n.previousMonth,
            icon: const Icon(Icons.chevron_left),
            onPressed: context.read<HistoryCubit>().previousMonth,
          ),
          Text(
            label,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          IconButton(
            tooltip: context.l10n.nextMonth,
            icon: const Icon(Icons.chevron_right),
            onPressed: context.read<HistoryCubit>().nextMonth,
          ),
        ],
      ),
    );
  }
}

class _MonthSummary extends StatelessWidget {
  const _MonthSummary({required this.state});

  final HistoryLoaded state;

  @override
  Widget build(BuildContext context) {
    final cheapest = state.cheapestDay;
    final dearest = state.dearestDay;

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Expanded so the three metrics share the width instead of
            // claiming their intrinsic size and overflowing a 390pt phone.
            Expanded(
              child: _SummaryMetric(
                label: context.l10n.monthAverage,
                value: state.monthlyAverage,
              ),
            ),
            if (cheapest != null)
              Expanded(
                child: _SummaryMetric(
                  label: context.l10n.cheapestDay,
                  value: cheapest.average,
                  day: cheapest.localDate,
                ),
              ),
            if (dearest != null)
              Expanded(
                child: _SummaryMetric(
                  label: context.l10n.dearestDay,
                  value: dearest.average,
                  day: dearest.localDate,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({required this.label, required this.value, this.day});

  final String label;
  final Decimal? value;

  /// The day this metric refers to, when it names one.
  final String? day;

  @override
  Widget build(BuildContext context) {
    final date = day?.asCalendarDate;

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
          // Never 0.00000 for a month with no data — an em dash instead.
          value.asPriceOr('—'),
          style: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: value != null && value! < Decimal.zero
                ? context.colorScheme.tertiary
                : null,
          ),
        ),
        Text(
          date == null
              ? TextAmountNoTax.defaultUnit
              : DateFormat.MMMd(
                  context.locale.toLanguageTag(),
                ).format(date),
          style: context.textTheme.labelSmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        spacing: 8,
        children: [
          Text(
            context.l10n.cheaperLegend,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          Expanded(
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                gradient: LinearGradient(
                  colors: [
                    context.colorScheme.primary.withValues(alpha: 0.12),
                    context.colorScheme.primary.withValues(alpha: 0.67),
                  ],
                ),
              ),
            ),
          ),
          Text(
            context.l10n.dearerLegend,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyBody extends StatelessWidget {
  const _EmptyBody({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      child: Column(
        spacing: 12,
        children: [
          Icon(
            Icons.event_busy,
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

  final HistoryError state;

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
              // Branch on the code, never the message.
              state.isUserError
                  ? context.l10n.badRequest
                  : context.l10n.somethingWentWrong,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium,
            ),
            FilledButton(
              onPressed: () => context.read<HistoryCubit>().loadMonth(
                year: state.year,
                month: state.month,
              ),
              child: Text(context.l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
