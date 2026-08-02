import 'package:app/models/enums/lottie_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/widget_builder/google_ad/ad_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/text_amount_no_tax_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/text_amount_tax_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/time_period_builder.dart';
import 'package:app/presentation/dashboard/widgets/lottie_loader.dart';
import 'package:app/presentation/l10n/l10n.dart';
import 'package:app/presentation/router/powerbill_screen_enum.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// The dashboard body, laid out for the current orientation.
///
/// ## Scrolls only when it has to
///
/// `SliverFillRemaining(hasScrollBody: false)` gives the spacers a bounded
/// height so everything centres on a normal screen, and lets the content
/// scroll once it no longer fits — which is what keeps the screen usable at
/// large accessibility font scales, where these prices grow considerably.
///
/// This sizes its child by **intrinsic height**, so every descendant has to be
/// measurable. That is why `MarqueeText` must not reintroduce the
/// `LayoutBuilder` it used to build: it made the screen unmeasurable and
/// crashed the viewport with `Null check operator used on a null value`.
class ResponsiveDashboard extends StatelessWidget {
  const ResponsiveDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      selectionControls: context.textSelectionControls,
      child: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: context.isPortrait
                ? const _PortraitLayout()
                : const _LandscapeLayout(),
          ),
        ],
      ),
    );
  }
}

class _PortraitLayout extends StatelessWidget {
  const _PortraitLayout();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        const TextAmountNoTaxBuilder(),
        const TextAmountTaxBuilder(),
        LoattieLoader(
          LottieEnum.lightbulb,
          loop: true,
          label: context.l10n.energyConsumptionForecast,
          onPressed: () =>
              context.go(PowerbillScreenEnum.dashboardDayTrend.path),
        ),
        const TimePeriodBuilder(),
        const Spacer(),
        const AdBuilder(),
      ],
    );
  }
}

class _LandscapeLayout extends StatelessWidget {
  const _LandscapeLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Both halves are Flexible so neither can push the other off screen.
        // The animation is intrinsically sized, so on a narrow landscape
        // window it would otherwise overflow the row.
        Flexible(
          child: LoattieLoader(
            LottieEnum.lightbulb,
            loop: true,
            label: context.l10n.energyConsumptionForecast,
            onPressed: () =>
                context.go(PowerbillScreenEnum.dashboardDayTrend.path),
          ),
        ),
        const Flexible(
          child: Column(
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
        ),
      ],
    );
  }
}
