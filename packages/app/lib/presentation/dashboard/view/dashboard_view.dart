import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/enums/lottie_enum.dart';
import 'package:power_bill/presentation/dashboard/cubit/powerbill_cubit.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/date_builder.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/text_amount_no_tax_builder.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/text_amount_tax_builder.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/time_period_builder.dart';
import 'package:power_bill/presentation/dashboard/widgets/date_timer.dart';
import 'package:power_bill/presentation/dashboard/widgets/icon_button.dart';
import 'package:power_bill/presentation/dashboard/widgets/lottie_loader.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';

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
            onPressed: () {},
          ),
        ],
      ),
      body: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextAmountNoTaxBuilder(),
          TextAmountTaxBuilder(),
          LoattieLoader(LottieEnum.lightbulb, loop: true),
          TimePeriodBuilder(),
        ],
      ),
    );
  }
}

//https://github.com/Purehi/Musicum/blob/main/pubspec.yaml
//https://github.com/hacksider/Deep-Live-Cam
