import 'dart:async';

import 'package:app/models/enums/key_enum.dart';
import 'package:app/models/extensions/sheet_extension.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/day_trend/widgets/day_prices_sheet.dart';
import 'package:app/presentation/day_trend/widgets/trend_chart.dart';
import 'package:app/presentation/widgets/held_still.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The day's curve, on the dashboard itself.
///
/// ## Why it is here and the lightbulb is not
///
/// This used to be the tablet layout's privilege; a phone got an animated
/// lightbulb and the curve a tap away. The curve is the app's own data drawn
/// well and the one thing on the first screen nothing else in the category
/// has, and a third of the screen is enough for it to read on a phone. It is
/// still the way to the hourly list, opened on a sheet: see `DayPricesSheet`.
///
/// ## The wrappers
///
/// `Semantics` because fl_chart emits none, so without it the chart is a
/// silent gap that also happens to be a button. `HitTestBehavior.opaque`
/// because the default defers the hit test to the child, which is
/// deliberately transparent to pointers, so nothing was hit at all.
/// `IgnorePointer` because fl_chart's touch and pinch recognisers win against
/// a detector wrapped around them, so the tap did nothing. `HeldStill` so a
/// failed load's placeholder stops sweeping.
final class DayChartBuilder extends StatelessWidget {
  const DayChartBuilder({required this.height, super.key});

  /// How tall to draw it. Fixed rather than flexible: the dashboard is
  /// measured by intrinsic height, where a flex child contributes nothing.
  final double height;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) => Semantics(
        label: bContext.l10n.dayPrices,
        button: true,
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => unawaited(_open(bContext)),
          child: SizedBox(
            height: height,
            child: IgnorePointer(
              child: HeldStill(
                still: state is PowerbillError,
                child: _chart(state),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Shows the day's intervals over the dashboard.
  ///
  /// The cubit travels with the sheet, which is built in the root overlay
  /// above wherever the tab installed its providers. Without this the list
  /// finds no state and shimmers for ever.
  Future<void> _open(BuildContext context) => context.showSheet(
    KeyEnum.dayPricesKey.key,
    showDragHandle: true,
    child: BlocProvider.value(
      value: context.read<PowerbillCubit>(),
      child: const DayPricesSheet(),
    ),
  );

  /// The curve, sized from the room it is given rather than from the window.
  ///
  /// Left to itself the chart takes the width of the whole window, which in a
  /// two-column row is twice the room there is, and it spaces its time axis
  /// by how wide it is: told the wrong width it crowds the labels together.
  /// Safe under the dashboard's intrinsic-height measurement because the box
  /// around it is a fixed height, which answers without asking the child.
  Widget _chart(PowerbillState state) => LayoutBuilder(
    builder: (lContext, constraints) => switch (state) {
      PowerbillLoading() || PowerbillError() => TrendChart.shimmer(
        height: height,
        width: constraints.maxWidth,
      ),
      PowerbillLoaded() => TrendChart(
        height: height,
        width: constraints.maxWidth,
        powerbills: state.powerbills,
        current: state.currentPowerbill,
      ),
    },
  );
}
