import 'package:app/background/live_activity.dart';
import 'package:app/models/price_series.dart';
import 'package:app/presentation/best_hours/cubit/appliances/appliances_cubit.dart';
import 'package:app/presentation/best_hours/cubit/best_hours_cubit.dart';
import 'package:app/presentation/best_hours/cubit/countdown/countdown_cubit.dart';
import 'package:app/presentation/best_hours/cubit/runs/runs_cubit.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/view/best_hours_view.dart';
import 'package:app/presentation/settings/cubit/series/price_series_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// "When should I run the washing machine?"
///
/// Replaces the placeholder that used to occupy this tab.
class BestHoursScreen extends StatelessWidget {
  const BestHoursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (bpContext) {
            // Started, not awaited: `load` is `@awaitNotRequired` and the
            // cubit emits its loading state at once.
            return BestHoursCubit(bpContext.read<PowerbillRepository>())
              ..load();
          },
        ),
        // Here rather than above the router: nothing else asks what a
        // household owns, and this tab is a branch of a shell route, so its
        // providers outlive every switch away from it.
        BlocProvider(
          create: (bpContext) =>
              AppliancesCubit(bpContext.read<PreferencesDataSource>()),
        ),
        // Asked once, on the way in: whether the lock screen will take a
        // countdown at all decides whether the button exists.
        BlocProvider(
          create: (_) => CountdownCubit(const LiveActivity())..check(),
        ),
        BlocProvider(
          create: (bpContext) =>
              RunsCubit(bpContext.read<PreferencesDataSource>()),
        ),
      ],
      // Deleting the appliance being planned for has to move the selection,
      // or the screen goes on ranking a window for something that is no
      // longer offered, with no chip selected to say so.
      child: MultiBlocListener(
        listeners: [
          BlocListener<AppliancesCubit, List<Appliance>>(
            listener: (lContext, custom) =>
                lContext.read<BestHoursCubit>().dropIfMissing(custom),
          ),
          // The other series is a different day of prices, so the ranking has
          // to be redone against it.
          BlocListener<PriceSeriesCubit, PriceSeries>(
            listener: (lContext, _) => lContext.read<BestHoursCubit>().load(),
          ),
        ],
        child: const BestHoursView(),
      ),
    );
  }
}
