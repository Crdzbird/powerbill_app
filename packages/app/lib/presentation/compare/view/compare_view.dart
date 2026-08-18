import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/compare/widgets/source_card.dart';
import 'package:app/presentation/compare/widgets/tariff_verdict_card.dart';
import 'package:app/presentation/dashboard/widgets/generation_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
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
                  SourceCard(comparison: comparisons[index]),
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
          // Another fact about the day as a whole, next to the prices for it.
          const SliverToBoxAdapter(child: GenerationCard()),
          // Last, under everything everybody sees: this one is about the
          // reader rather than about Spain.
          const SliverToBoxAdapter(child: TariffVerdictCard()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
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
