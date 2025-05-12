import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:power_bill/presentation/day_trend/widgets/trend_chart.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';

class DayTrendView extends StatelessWidget {
  const DayTrendView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Flexible(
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
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: BlocBuilder<PowerbillCubit, PowerbillState>(
                    builder: (bContext, state) {
                      return switch (state) {
                        PowerbillLoading() || PowerbillError() =>
                          TrendChart.shimmer(height: context.height * 0.7),
                        PowerbillLoaded() => TrendChart(
                          height: context.height * 0.7,
                          powerbills: state.powerbills.transformTimes(),
                        ),
                      };
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
