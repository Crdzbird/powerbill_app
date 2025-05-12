import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:power_bill/presentation/day_trend/day_trend_view.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

class DayTrendScreen extends StatelessWidget {
  const DayTrendScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (bpContext) =>
              PowerbillCubit(bpContext.read<PowerbillRepository>())
                ..localPowerbills(DateTime.now().toUtcNoTime()),
      child: const DayTrendView(),
    );
  }
}
