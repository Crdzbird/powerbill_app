import 'dart:async';

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/view/dashboard_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (bpContext) {
        final cubit = PowerbillCubit(
          bpContext.read<PowerbillRepository>(),
          // The dashboard is where the day is loaded, so it is where the
          // home-screen widget gets told about it.
          widgetPublisher: const HomeWidgetPublisher(
            iOSAppGroupId: powerbillAppGroupId,
          ),
          localizations: bpContext.l10n,
        );
        // Fire-and-forget on purpose: the cubit emits loading
        // immediately and the UI renders from its stream.
        unawaited(cubit.fetchPowerbills());
        return cubit;
      },
      child: const DashboardView(),
    );
  }
}
