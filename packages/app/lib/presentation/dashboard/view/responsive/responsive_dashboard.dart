import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:power_bill/models/enums/lottie_enum.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/google_ad/ad_builder.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/text_amount_no_tax_builder.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/text_amount_tax_builder.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/time_period_builder.dart';
import 'package:power_bill/presentation/dashboard/widgets/lottie_loader.dart';
import 'package:power_bill/presentation/l10n/l10n.dart';
import 'package:power_bill/presentation/router/powerbill_screen_enum.dart';

class ResponsiveDashboard extends StatelessWidget {
  const ResponsiveDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    if (context.isPortrait) {
      return SelectionArea(
        selectionControls: context.textSelectionControls,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            const TextAmountNoTaxBuilder(),
            const TextAmountTaxBuilder(),
            LoattieLoader(
              LottieEnum.lightbulb,
              loop: true,
              label: context.l10n.energyConsumptionForecast,
              onPressed: () => context.go(PowerbillScreenEnum.dayTrend.path),
            ),
            const TimePeriodBuilder(),
            const Spacer(),
            const AdBuilder(),
          ],
        ),
      );
    }
    return SelectionArea(
      selectionControls: context.textSelectionControls,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          LoattieLoader(
            LottieEnum.lightbulb,
            loop: true,
            label: context.l10n.energyConsumptionForecast,
            onPressed: () => context.go(PowerbillScreenEnum.dayTrend.path),
          ),
          const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              TextAmountNoTaxBuilder(),
              TextAmountTaxBuilder(),
              TimePeriodBuilder(),
              Spacer(),
              AdBuilder(),
            ],
          ),
        ],
      ),
    );
  }
}
