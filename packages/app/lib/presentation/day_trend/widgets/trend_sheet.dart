import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/day_trend/widgets/trend_grid.dart';
import 'package:app/presentation/widgets/platform_draggable_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The day's prices, on a sheet that drags up over the chart.
///
/// ## Why the sizes are computed rather than written down
///
/// The sheet is placed as a fraction of the box it is given, and when the
/// shell extends its body behind the frosted tab bar that box runs to the
/// bottom of the screen instead of stopping at the bar. Left alone every
/// fraction then resolves that much lower — the handle ends up beneath the bar
/// and takes the list with it, which is exactly how this screen lost its
/// prices the first time the body was extended.
class TrendSheet extends StatelessWidget {
  const TrendSheet({super.key});

  /// The resting height, as a fraction of the area you can actually see.
  static const double _collapsed = .15;

  @override
  Widget build(BuildContext context) {
    // A LayoutBuilder is safe here: a Stack hands its children bounded
    // constraints. It is not safe in the dashboard body, which is measured by
    // intrinsic height and renders nothing at all if it meets one — the same
    // distinction that made TrendPriceBar a FractionallySizedBox.
    return LayoutBuilder(
      builder: (layoutContext, constraints) {
        final inset = MediaQuery.paddingOf(layoutContext).bottom;
        final height = constraints.maxHeight;

        // Remaps a fraction of the visible area onto the same fraction of the
        // taller box, so the sheet rests where it always rested and merely
        // continues underneath the bar. The identity when nothing overlaps,
        // which is every case where the effect is off.
        double above(double fraction) => height <= inset
            ? fraction
            : fraction * (1 - inset / height) + inset / height;

        return PlatformDraggableSheet(
          initialChildSize: above(_collapsed),
          minChildSize: above(_collapsed),
          // Landscape has far less height to give away, so the expanded sheet
          // takes a larger share of it to stay usable.
          maxChildSize: above(context.isPortrait ? .35 : .6),
          builder: (pBContext, scrollController) =>
              BlocBuilder<PowerbillCubit, PowerbillState>(
                builder: (bContext, state) => switch (state) {
                  PowerbillLoading() || PowerbillError() => TrendGrid.shimmer(
                    scrollController: scrollController,
                  ),
                  PowerbillLoaded() => TrendGrid(
                    powerbills: state.powerbills,
                    scrollController: scrollController,
                  ),
                },
              ),
        );
      },
    );
  }
}
