import 'package:app/models/extensions/period_range.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/cubit/tomorrow/tomorrow_cubit.dart';
import 'package:app/presentation/dashboard/widget_builder/cheapest_ahead.dart';
import 'package:app/presentation/dashboard/widgets/cheapest_today.dart';
import 'package:app/presentation/dashboard/widgets/tomorrow_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The two facts under the curve: the cheapest hour, and tomorrow.
///
/// Side by side, equal height, so they are read as a pair and compared. A
/// past day browsed from the calendar has no tomorrow worth offering, so the
/// cheapest hour takes the row on its own.
///
/// Past one and a half times the text size they stack instead. A price and a
/// sentence no longer fit half a phone there, and a figure that scales down
/// to fit is worse than one that moves to the next line.
final class DayTiles extends StatelessWidget {
  /// Creates the row.
  const DayTiles({super.key});

  static const double _stackAt = 1.5;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        if (state is! PowerbillLoaded) return const SizedBox.shrink();
        final cheapest = cheapestAhead(state) ?? state.cheapestPowerbill;
        if (cheapest == null) return const SizedBox.shrink();

        final tiles = [
          CheapestToday(
            amount: cheapest.value,
            taxed: cheapest.valueWithTax,
            period: cheapest.rangeIn(context),
            ahead: cheapest != state.cheapestPowerbill,
            band: bandInDay(state, cheapest),
          ),
          if (state.currentPowerbill != null)
            BlocBuilder<TomorrowCubit, List<PowerbillEntity>>(
              builder: (_, tomorrow) =>
                  TomorrowTile(today: state.powerbills, tomorrow: tomorrow),
            ),
        ];
        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: PowerbillSpacing.space6,
          ),
          child: _arrange(bContext, tiles),
        );
      },
    );
  }

  Widget _arrange(BuildContext context, List<Widget> tiles) {
    if (MediaQuery.textScalerOf(context).scale(1) >= _stackAt) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: PowerbillSpacing.space3,
        children: tiles,
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: PowerbillSpacing.space3,
        children: [for (final tile in tiles) Expanded(child: tile)],
      ),
    );
  }
}
