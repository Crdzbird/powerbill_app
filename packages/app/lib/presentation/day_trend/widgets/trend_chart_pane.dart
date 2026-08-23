import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/day_trend/widgets/trend_chart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The chart half of the day trend screen.
///
/// Its own widget because both layouts of that screen draw it: the phone one
/// above a sheet that drags up over it, and the wide one beside the list
/// rather than under it.
class TrendChartPane extends StatelessWidget {
  const TrendChartPane({this.height, super.key});

  /// How tall to draw, or null to fill whatever it is given. Null is the
  /// wide layout, where the row hands both halves the same height.
  final double? height;

  @override
  Widget build(BuildContext context) {
    // fl_chart emits no semantics of its own, so to a screen reader the chart
    // is a silent gap between the bar and the list. Labelled as one image that
    // points at the list, which carries the same numbers in a form that can
    // actually be read out hour by hour.
    return Semantics(
      label: context.l10n.a11yChart,
      image: true,
      excludeSemantics: true,
      // Measured rather than read off the window. The chart sizes its own
      // time axis by how wide it is, and in the wide layout it has half a
      // window rather than one: told the window's width it spaces seven
      // labels into a space that fits four.
      child: LayoutBuilder(
        builder: (lContext, constraints) =>
            BlocBuilder<PowerbillCubit, PowerbillState>(
              builder: (bContext, state) {
                final drawn = height ?? constraints.maxHeight;
                return switch (state) {
                  PowerbillLoading() || PowerbillError() => TrendChart.shimmer(
                    height: drawn,
                    width: constraints.maxWidth,
                  ),
                  PowerbillLoaded() => TrendChart(
                    height: drawn,
                    width: constraints.maxWidth,
                    powerbills: state.powerbills,
                  ),
                };
              },
            ),
      ),
    );
  }
}
