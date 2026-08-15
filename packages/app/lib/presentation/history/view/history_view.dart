import 'package:app/presentation/history/cubit/history_cubit.dart';
import 'package:app/presentation/history/widgets/history_legend.dart';
import 'package:app/presentation/history/widgets/month_grid.dart';
import 'package:app/presentation/history/widgets/month_summary.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The grid scrolls under the pane on a short screen or a six-row month.
      // Without this the Scaffold reserves the strip and the grid stops at it.
      extendBodyBehindAppBar: GlassScope.isActiveIn(context),
      appBar: GlassAppBar(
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
          SliverToBoxAdapter(child: MonthSummary(state: state)),
          MonthGrid(
            state: state,
            onDaySelected: (localDate) => context.push(
              PowerbillRoutes.dayTrend.path,
              extra: {'localDate': localDate},
            ),
          ),
          const SliverToBoxAdapter(child: HistoryLegend()),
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
    // Month and year in the active locale, which has no timezone. `dir` stays
    // untyped — intl exports a colliding TextDirection.
    final dir = Directionality.of(context);
    final label = DateFormat.yMMMM(
      context.locale.toLanguageTag(),
    ).format(DateTime.utc(state.year, state.month));

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          PlatformIconButton(
            tooltip: context.l10n.previousMonth,
            onPressed: context.read<HistoryCubit>().previousMonth,
            child: Icon(Icons.chevron_left, textDirection: dir),
          ),
          Text(
            label,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          PlatformIconButton(
            tooltip: context.l10n.nextMonth,
            onPressed: context.read<HistoryCubit>().nextMonth,
            child: Icon(Icons.chevron_right, textDirection: dir),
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
    return SystemState.empty(
      icon: Icons.event_busy,
      message: message,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
    );
  }
}

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.state});

  final HistoryError state;

  @override
  Widget build(BuildContext context) {
    return SystemState(
      // A 400 is the caller's fault — branch on the code, not the message.
      message: state.isUserError
          ? context.l10n.badRequest
          : context.l10n.somethingWentWrong,
      onRetry: () => context.read<HistoryCubit>().loadMonth(
        year: state.year,
        month: state.month,
      ),
      retryLabel: context.l10n.retry,
    );
  }
}
