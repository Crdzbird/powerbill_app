import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/day_trend/widgets/trend_chart.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The day's curve, on the dashboard itself.
///
/// For the layouts wide enough to carry it. On a phone the day is a tap away
/// behind the animation, which is the right trade when the alternative is a
/// chart two centimetres tall. A tablet has the room to answer "what does
/// today look like" without the tap, and filling that room with a larger
/// animation would be showing more of the same rather than more.
///
/// Still a way through to the full screen, because the list of intervals with
/// tax and without only exists there.
class DayChartBuilder extends StatelessWidget {
  const DayChartBuilder({required this.height, super.key});

  /// How tall to draw it. Fixed rather than flexible: the dashboard is
  /// measured by intrinsic height, where a flex child contributes nothing.
  final double height;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        // Measured rather than assumed. Left to itself the chart takes the
        // width of the whole window, which inside a column of a two-column
        // row is twice the room there is, and it also spaces its time axis by
        // how wide it is: told the wrong width it crowds the labels into each
        // other. Safe under the dashboard's intrinsic-height measurement
        // because the box around it is a fixed height, which is answer enough
        // without asking the child.
        final chart = LayoutBuilder(
          builder: (lContext, constraints) => switch (state) {
            PowerbillLoading() || PowerbillError() => TrendChart.shimmer(
              height: height,
              width: constraints.maxWidth,
            ),
            PowerbillLoaded() => TrendChart(
              height: height,
              width: constraints.maxWidth,
              powerbills: state.powerbills,
            ),
          },
        );

        // fl_chart emits no semantics, so without this the chart is a silent
        // gap that also happens to be a button.
        return Semantics(
          label: bContext.l10n.energyConsumptionForecast,
          button: true,
          excludeSemantics: true,
          child: GestureDetector(
            // Opaque, not the default. The default defers the hit test to the
            // child, and the child below is deliberately transparent to
            // pointers, so between the two of them nothing was hit at all.
            behavior: HitTestBehavior.opaque,
            onTap: () => bContext.go(PowerbillRoutes.dayTrend.path),
            child: SizedBox(
              height: height,
              // The chart claims the gesture otherwise. fl_chart installs its
              // own recognisers for touching a point and for pinching to
              // scale, and they win against a detector wrapped around it, so
              // the tap through to the full screen did nothing at all. None of
              // that interaction is wanted here: this is a preview of the day,
              // and everything you can do with it lives on the other side of
              // the tap.
              child: IgnorePointer(child: chart),
            ),
          ),
        );
      },
    );
  }
}
