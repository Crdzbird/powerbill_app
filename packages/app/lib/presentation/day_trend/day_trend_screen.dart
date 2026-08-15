import 'dart:async';

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/day_trend/day_trend_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// A single day's price trend.
///
/// `localDate` is a plain `yyyy-MM-dd` string — a calendar day, not an
/// instant.
class DayTrendScreen extends StatelessWidget {
  const DayTrendScreen({super.key, this._localDate});

  final String? _localDate;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (bpContext) {
        final cubit = PowerbillCubit(
          bpContext.read<PowerbillRepository>(),
        );
        // Fire-and-forget: the cubit emits loading immediately.
        // A null day means "today", which the cubit resolves from the
        // tariff data rather than the device clock.
        unawaited(cubit.localPowerbills(_localDate));
        return cubit;
      },
      child: const DayTrendView(),
    );
  }
}
