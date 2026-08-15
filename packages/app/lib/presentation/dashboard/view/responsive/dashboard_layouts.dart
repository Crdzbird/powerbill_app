import 'package:app/models/enums/lottie_enum.dart';
import 'package:app/presentation/dashboard/widget_builder/cheapest_today_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/price_hero_builder.dart';
import 'package:app/presentation/dashboard/widgets/lottie_loader.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The dashboard stacked for a portrait phone.
///
/// Both layouts are measured by intrinsic height — see `ResponsiveDashboard`
/// for why — so nothing in here may be sized by a flex factor or built inside
/// a `LayoutBuilder`.
class PortraitDashboard extends StatelessWidget {
  const PortraitDashboard({super.key});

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

/// The same content side by side, for landscape and for a wide window.
class LandscapeDashboard extends StatelessWidget {
  const LandscapeDashboard({super.key});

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
            onPressed: () => context.go(PowerbillRoutes.dayTrend.path),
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
