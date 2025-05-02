import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:power_bill/presentation/dashboard/widgets/current_time.dart';
import 'package:power_bill/presentation/dashboard/widgets/time_period.dart';

class TimePeriodBuilder extends StatelessWidget {
  const TimePeriodBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        return switch (state) {
          PowerbillLoading() || PowerbillError() => CurrentTime.shimmer(),
          PowerbillLoaded() => TimePeriod.period(
            from: state.currentPowerbill.start,
            to: state.currentPowerbill.end,
          ),
        };
      },
    );
  }
}
