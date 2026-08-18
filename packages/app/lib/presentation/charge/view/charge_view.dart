import 'package:app/presentation/charge/cubit/charge_cubit.dart';
import 'package:app/presentation/charge/widgets/charge_inputs.dart';
import 'package:app/presentation/charge/widgets/charge_plan_list.dart';
import 'package:app/presentation/charge/widgets/charge_summary.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Planning a car charge across the cheapest hours of the night.
class ChargeView extends StatelessWidget {
  const ChargeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Or the body stops at the pane and the glass frosts a blank strip.
      extendBodyBehindAppBar: GlassScope.isActiveIn(context),
      appBar: GlassAppBar(
        centerTitle: true,
        title: Text(
          context.l10n.chargeTitle,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: BlocBuilder<ChargeCubit, ChargeState>(
        builder: (bContext, state) => switch (state) {
          ChargeLoading() => const Center(
            child: CircularProgressIndicator.adaptive(),
          ),
          ChargeReady() => _Body(state: state),
        },
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.state});

  final ChargeReady state;

  @override
  Widget build(BuildContext context) {
    final plan = state.plan;

    return AdaptiveScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Text(
              context.l10n.chargeSubtitle,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(child: ChargeInputs(state: state)),
        if (state.intervals.isEmpty)
          SliverToBoxAdapter(
            child: SystemState.empty(
              icon: Icons.cloud_off,
              message: context.l10n.noPricesYet,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 40,
              ),
            ),
          )
        else ...[
          SliverToBoxAdapter(child: ChargeSummary(plan: plan)),
          SliverToBoxAdapter(child: ChargePlanList(plan: plan)),
        ],
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
