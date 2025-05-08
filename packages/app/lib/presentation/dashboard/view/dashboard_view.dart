import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:power_bill/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:power_bill/presentation/dashboard/view/responsive/responsive_dashboard.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/date_builder.dart';
import 'package:power_bill/presentation/dashboard/widgets/date_timer.dart';
import 'package:power_bill/presentation/dashboard/widgets/icon_button.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/router/powerbill_screen_enum.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButtonWidget(
          tooltip: context.l10n.update,
          child: const Icon(Icons.refresh),
          onPressed:
              () => context.read<PowerbillCubit>().fetchPowerbills(
                DateTime.now().toUtcNoTime(),
                refresh: true,
              ),
        ),
        centerTitle: true,
        flexibleSpace: Align(
          alignment: AlignmentDirectional.bottomCenter,
          child: DateTimer(
            onTick:
                (current) =>
                    context.read<PowerbillCubit>().checkCurrentTariff(current),
          ),
        ),
        title: const DateBuilder(),
        actions: [
          IconButtonWidget(
            tooltip: context.l10n.settings,
            child: const Icon(Icons.settings),
            onPressed: () => context.go(PowerbillScreenEnum.settings.path),
          ),
        ],
      ),
      body: const ResponsiveDashboard(),
    );
  }
}
