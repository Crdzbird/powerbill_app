import 'package:app/background/price_alert_gate.dart';
import 'package:app/background/watch_link.dart';
import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/view/dashboard_view.dart';
import 'package:app/presentation/dashboard/widget_builder/language_refetch.dart';
import 'package:app/presentation/settings/cubit/series/price_series_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Resolved here, not inside `create`. Reading localisations subscribes to
    // an InheritedWidget, and `create` runs once in a lifecycle that can never
    // be rebuilt — doing it there throws "tried to listen to an
    // InheritedWidget in a life-cycle that will never be called again".
    final l10n = context.l10n;

    return BlocProvider(
      create: (bpContext) {
        // Started, not awaited: `fetchPowerbills` is `@awaitNotRequired`,
        // the cubit emits loading immediately and the UI renders from its
        // stream.
        return PowerbillCubit(
          bpContext.read<PowerbillRepository>(),
          // The dashboard is where the day is loaded, so it is where the
          // home-screen widget gets told about it.
          widgetPublisher: HomeWidgetPublisher(
            iOSAppGroupId: powerbillAppGroupId,
            // The same day, on to a paired watch. It cannot read the App
            // Group: a watch app is a separate installation on separate
            // hardware, so the phone has to send it.
            onPublished: const WatchLink().publish,
          ),
          localizations: l10n,
        )..fetchPowerbills();
      },
      // Inside the provider, so it hears the day this screen loads, and around
      // the view rather than in it, so a rebuild of the dashboard is not a
      // reason to go back to the OS.
      child: BlocListener<PriceSeriesCubit, PriceSeriesState>(
        listenWhen: (previous, current) =>
            previous.selected != current.selected,
        // Choosing the other series has to fetch it, and `refresh` is what
        // makes it happen: the plain call is a no-op while the same tariff day
        // is on screen, and the day has not changed. Only the prices have.
        listener: (lContext, _) =>
            lContext.read<PowerbillCubit>().fetchPowerbills(refresh: true),
        child: const LanguageRefetch(
          child: PriceAlertGate(child: DashboardView()),
        ),
      ),
    );
  }
}
