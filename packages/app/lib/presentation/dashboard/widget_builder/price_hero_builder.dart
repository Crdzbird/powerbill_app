import 'package:app/models/day_shape.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/widgets/price_hero.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Feeds [PriceHero] the current hour and the day it sits in.
///
/// Both are needed, and the second is the reason this exists: a price on its
/// own cannot be banded. Without the rest of the day there is nothing to say
/// whether fourteen cents is a bargain or the peak.
class PriceHeroBuilder extends StatelessWidget {
  const PriceHeroBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        if (state is! PowerbillLoaded) return const _HeroPlaceholder();

        final current = state.currentPowerbill;
        final shape = dayShapeOf(state.powerbills);
        // No interval covers right now, or there is no day to measure it
        // against. Either way there is no verdict to give, and inventing one
        // would be worse than showing none.
        if (current == null || shape == null) return const _HeroPlaceholder();

        final value = current.value.toDouble();
        return PriceHero(
          amount: current.value,
          amountLabel: current.amountLabel,
          taxed: current.valueWithTax,
          period: current.displayRange,
          band: PriceBand.of(
            value,
            min: shape.min,
            max: shape.max,
            average: shape.average,
          ),
          position: positionIn(shape, value),
        );
      },
    );
  }
}

/// Holds the hero's height while there is nothing to put in it, so the screen
/// does not jump when the prices arrive.
class _HeroPlaceholder extends StatelessWidget {
  const _HeroPlaceholder();

  @override
  Widget build(BuildContext context) => const SizedBox(height: 160);
}
