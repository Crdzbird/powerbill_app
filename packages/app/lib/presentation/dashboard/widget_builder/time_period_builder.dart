import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/widgets/time_period.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

class TimePeriodBuilder extends StatelessWidget {
  const TimePeriodBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        return switch (state) {
          PowerbillLoading() || PowerbillError() => TimePeriod.shimmer(),
          PowerbillLoaded(currentPowerbill: null) => TimePeriod.shimmer(),
          // The publisher's own label, printed verbatim.
          PowerbillLoaded(:final currentPowerbill) => TimePeriod.period(
            label: currentPowerbill!.displayRange,
          ),
        };
      },
    );
  }
}
