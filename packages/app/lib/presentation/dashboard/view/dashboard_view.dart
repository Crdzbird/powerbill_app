import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/view/responsive/responsive_dashboard.dart';
import 'package:app/presentation/dashboard/widget_builder/band_wash_builder.dart';
import 'package:app/presentation/dashboard/widget_builder/date_builder.dart';
import 'package:app/presentation/dashboard/widgets/tariff_ticker.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The first screen: the tariff day in the bar, the day itself below it.
///
/// The bar carries the date and nothing else. It used to carry a running
/// clock under it, which is what `TariffTicker` is now for: the tick is still
/// needed, the seconds were not.
///
/// History and Settings are pushed rather than gone to. Both are top-level
/// routes, so `go` would replace the stack with a single entry and Android's
/// back gesture would exit the app instead of returning here.
final class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return BandWashBuilder(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: GlassAppBar(
          leading: PlatformIconButton(
            tooltip: context.l10n.a11yRefresh,
            child: const Icon(Icons.refresh),
            onPressed: () =>
                context.read<PowerbillCubit>().fetchPowerbills(refresh: true),
          ),
          centerTitle: true,
          title: const DateBuilder(),
          actions: [
            PlatformIconButton(
              tooltip: context.l10n.history,
              child: const Icon(Icons.calendar_month),
              onPressed: () => context.push(PowerbillRoutes.history.path),
            ),
            PlatformIconButton(
              tooltip: context.l10n.settings,
              child: const Icon(Icons.settings),
              onPressed: () => context.push(PowerbillRoutes.settings.path),
            ),
          ],
        ),
        body: TariffTicker(
          onTick: (current) =>
              context.read<PowerbillCubit>().checkCurrentTariff(current),
          child: const ResponsiveDashboard(),
        ),
      ),
    );
  }
}
