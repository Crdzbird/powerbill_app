import 'package:app/models/enums/lottie_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/widget_builder/cheapest_today_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/price_hero_builder.dart';
import 'package:app/presentation/dashboard/widgets/lottie_loader.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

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
        const PriceHeroBuilder(),
        const SizedBox(height: PowerbillSpacing.space6),
        // Still the way through to the forecast, and still the thing that
        // makes the screen feel like this app — just no longer the largest
        // element on a screen whose subject is a number.
        //
        // A fixed height rather than Flexible: this column is measured by
        // intrinsic height, where a flex child contributes zero, and the
        // animation quietly collapsed to nothing.
        SizedBox(
          height: 180,
          child: LoattieLoader(
            LottieEnum.lightbulb,
            loop: true,
            label: context.l10n.energyConsumptionForecast,
            onPressed: () => context.go(PowerbillRoutes.dayTrend.path),
          ),
        ),
        const SizedBox(height: PowerbillSpacing.space6),
        const CheapestTodayBuilder(),
        const Spacer(),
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
                context.go(PowerbillRoutes.dayTrend.path),
          ),
        ),
        const Flexible(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              PriceHeroBuilder(),
              SizedBox(height: PowerbillSpacing.space5),
              CheapestTodayBuilder(),
              Spacer(),
            ],
          ),
        ),
      ],
    );
  }
}
