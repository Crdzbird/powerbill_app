import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:power_bill/presentation/dashboard/cubit/powerbill_cubit.dart';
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
        centerTitle: true,
        forceMaterialTransparency: true,

        title: Column(
          children: [
            const DateBuilder(),
            DateTimer(
              onTick:
                  (current) => context
                      .read<PowerbillCubit>()
                      .checkCurrentTariff(current),
            ),
          ],
        ),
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

//https://github.com/Purehi/Musicum/blob/main/pubspec.yaml
//https://github.com/hacksider/Deep-Live-Cam
