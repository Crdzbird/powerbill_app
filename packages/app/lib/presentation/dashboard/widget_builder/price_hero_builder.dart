import 'package:app/models/day_shape.dart';
import 'package:app/models/taxed_range.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/widgets/price_hero.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Feeds [PriceHero] the current hour and the day it sits in.
///
/// Both are needed, and the second is the reason this exists: a price on its
/// own cannot be banded, and it cannot be placed on a scale either. Without
/// the rest of the day there is nothing to say whether fourteen cents is a
/// bargain or the peak, and nothing to write at the ends of the bar.
///
/// Anything missing shows the placeholder rather than a hero. No interval
/// covers right now, or there is no day to measure it against: either way
/// there is no verdict to give, and inventing one would be worse than showing
/// none.
final class PriceHeroBuilder extends StatelessWidget {
  const PriceHeroBuilder({super.key});

  /// The height the hero holds while there is nothing to put in it, so the
  /// screen does not jump when the prices arrive. Measured from the rendered
  /// hero at the default text size.
  static const double placeholderHeight = 200;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        if (state is! PowerbillLoaded) return const _Placeholder();

        final current = state.currentPowerbill;
        final shape = dayShapeOf(state.powerbills);
        final range = taxedRangeOf(state.powerbills);
        if (current == null || shape == null) return const _Placeholder();
        if (range == null) return const _Placeholder();

        final value = current.value.toDouble();
        return PriceHero(
          amount: current.value,
          taxed: current.valueWithTax,
          period: current.displayRange,
          band: PriceBand.of(
            value,
            min: shape.min,
            max: shape.max,
            average: shape.average,
          ),
          position: positionIn(shape, value),
          low: range.low,
          high: range.high,
        );
      },
    );
  }
}

/// Holds the hero's slot until there is a price for it.
final class _Placeholder extends StatelessWidget {
  const _Placeholder();

  @override
  Widget build(BuildContext context) =>
      const SizedBox(height: PriceHeroBuilder.placeholderHeight);
}
