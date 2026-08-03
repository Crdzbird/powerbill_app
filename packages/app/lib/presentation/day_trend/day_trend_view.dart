import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/day_trend/widgets/trend_chart.dart';
import 'package:app/presentation/day_trend/widgets/trend_grid.dart';
import 'package:app/presentation/widgets/glass_app_bar.dart';
import 'package:app/presentation/widgets/platform_draggable_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class DayTrendView extends StatelessWidget {
  const DayTrendView({super.key});

  /// How tall the chart should be for the current orientation.
  ///
  /// Half the viewport is right in portrait. In landscape the viewport height
  /// roughly halves, and the draggable sheet already covers the bottom 15-35%
  /// of it, so the same fraction left the chart a couple of centimetres tall.
  /// Landscape gets a larger share and a floor.
  double _chartHeight(BuildContext context) {
    if (context.isPortrait) return context.height * 0.5;
    return (context.height * 0.75).clamp(240.0, context.height);
  }

  @override
  Widget build(BuildContext context) {
    // Pinned only when frosted. A bar that scrolls away has nothing to blur,
    // and the whole point is watching the chart pass under it.
    final glass = GlassScope.isActiveIn(context);
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  title: Text(
                    context.l10n.energyConsumptionForecast,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  centerTitle: true,
                  stretch: true,
                  pinned: glass,
                  backgroundColor: glass ? Colors.transparent : null,
                  surfaceTintColor: glass ? Colors.transparent : null,
                  elevation: glass ? 0 : null,
                  scrolledUnderElevation: glass ? 0 : null,
                  flexibleSpace: glassFlexibleSpace(context),
                ),
                SliverToBoxAdapter(
                  child: BlocBuilder<PowerbillCubit, PowerbillState>(
                    builder: (bContext, state) {
                      final height = _chartHeight(bContext);
                      return switch (state) {
                        PowerbillLoading() || PowerbillError() =>
                          TrendChart.shimmer(height: height),
                        PowerbillLoaded() => TrendChart(
                          height: height,
                          width: bContext.width,
                          powerbills: state.powerbills,
                        ),
                      };
                    },
                  ),
                ),
              ],
            ),
          ),
          PlatformDraggableSheet(
            initialChildSize: .15,
            minChildSize: .15,
            // Landscape has far less height to give away, so the expanded
            // sheet takes a larger share of it to stay usable.
            maxChildSize: context.isPortrait ? .35 : .6,
            builder: (pBContext, scrollController) {
              return BlocBuilder<PowerbillCubit, PowerbillState>(
                builder: (bContext, state) {
                  return switch (state) {
                    PowerbillLoading() || PowerbillError() => TrendGrid.shimmer(
                      scrollController: scrollController,
                    ),
                    PowerbillLoaded() => TrendGrid(
                      powerbills: state.powerbills,
                      scrollController: scrollController,
                    ),
                  };
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
