import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:power_bill/presentation/day_trend/widgets/trend_chart.dart';
import 'package:power_bill/presentation/day_trend/widgets/trend_grid.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/widgets/platform_draggable_sheet.dart';

class DayTrendView extends StatelessWidget {
  const DayTrendView({super.key});

  @override
  Widget build(BuildContext context) {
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
                ),
                SliverToBoxAdapter(
                  child: BlocBuilder<PowerbillCubit, PowerbillState>(
                    builder: (bContext, state) {
                      return switch (state) {
                        PowerbillLoading() || PowerbillError() =>
                          TrendChart.shimmer(height: bContext.height * 0.5),
                        PowerbillLoaded() => TrendChart(
                          height: bContext.height * 0.5,
                          width: bContext.width,
                          powerbills: state.powerbills.transformTimes(),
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
            maxChildSize: .35,
            builder: (pBContext, scrollController) {
              return BlocBuilder<PowerbillCubit, PowerbillState>(
                builder: (bContext, state) {
                  return switch (state) {
                    PowerbillLoading() || PowerbillError() => TrendGrid.shimmer(
                      scrollController: scrollController,
                    ),
                    PowerbillLoaded() => TrendGrid(
                      powerbills: state.powerbills.transformTimes(),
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
