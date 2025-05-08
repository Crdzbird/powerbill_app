import 'package:flutter/material.dart';
import 'package:power_bill/models/enums/lottie_enum.dart';
import 'package:power_bill/models/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/google_ad/ad_builder.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/text_amount_no_tax_builder.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/text_amount_tax_builder.dart';
import 'package:power_bill/presentation/dashboard/widget_builder/time_period_builder.dart';
import 'package:power_bill/presentation/dashboard/widgets/lottie_loader.dart';

class ResponsiveDashboard extends StatelessWidget {
  const ResponsiveDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    if (context.isPortrait) {
      return SelectionArea(
        selectionControls: context.textSelectionControls,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            TextAmountNoTaxBuilder(),
            TextAmountTaxBuilder(),
            LoattieLoader(LottieEnum.lightbulb, loop: true),
            TimePeriodBuilder(),
            Spacer(),
            AdBuilder(),
          ],
        ),
      );
    }
    return SelectionArea(
      selectionControls: context.textSelectionControls,
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          LoattieLoader(LottieEnum.lightbulb, loop: true),
          Column(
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
