import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/day_trend/widgets/trend_chart_pane.dart';
import 'package:app/presentation/day_trend/widgets/trend_grid.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The day trend screen where there is room for the list beside the chart.
///
/// The phone puts the list on a sheet that drags up over the chart, which is
/// what you do when a screen has one viewport and two things to show in it. A
/// tablet does not have that problem: the sheet rested at fifteen percent, so
/// the list was a strip along the bottom with a few hundred points of nothing
/// above it, and reading an hour off it meant dragging first.
///
/// Both halves are given the same height by the row, so the chart fills its
/// side and the list scrolls on its own.
class TrendColumns extends StatelessWidget {
  const TrendColumns({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.layout.margin),
      child: Row(
        children: [
          const Expanded(child: TrendChartPane()),
          SizedBox(width: context.layout.gutter),
          Expanded(
            child: BlocBuilder<PowerbillCubit, PowerbillState>(
              builder: (bContext, state) => switch (state) {
                PowerbillLoading() || PowerbillError() => TrendGrid.shimmer(),
                PowerbillLoaded() => TrendGrid(powerbills: state.powerbills),
              },
            ),
          ),
        ],
      ),
    );
  }
}
