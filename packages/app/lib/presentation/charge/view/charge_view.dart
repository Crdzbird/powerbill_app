import 'package:app/presentation/charge/cubit/charge_cubit.dart';
import 'package:app/presentation/charge/widgets/charge_inputs.dart';
import 'package:app/presentation/charge/widgets/charge_plan_list.dart';
import 'package:app/presentation/charge/widgets/charge_skeleton.dart';
import 'package:app/presentation/charge/widgets/charge_summary.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Planning a car charge across the cheapest hours of the night.
/// The cheapest hours to put a given amount of energy into a car.
///
/// The body extends behind the frosted bar, or it stops at the pane and the
/// glass frosts a blank strip.
///
/// The form and the plan it produces sit side by side where there is room.
/// This is the screen that gains most from the split: every field changes the
/// answer, and on one column the answer is under the keyboard while it is
/// being typed.
final class ChargeView extends StatelessWidget {
  const ChargeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          ChargeLoading() => const ChargeSkeleton(),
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
      maxContentWidth: SplitBody.capFor(context),
      slivers: [
        SliverToBoxAdapter(
          child: SplitBody(
            primary: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Text(
                  context.l10n.chargeSubtitle,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              ChargeInputs(state: state),
            ],
            secondary: [
              if (state.intervals.isEmpty)
                SystemState.empty(
                  icon: Icons.cloud_off,
                  message: context.l10n.noPricesYet,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 40,
                  ),
                )
              else ...[
                ChargeSummary(plan: plan),
                ChargePlanList(plan: plan),
              ],
            ],
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
