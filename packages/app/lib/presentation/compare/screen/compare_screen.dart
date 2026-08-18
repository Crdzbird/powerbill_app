import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/compare/cubit/verdict/tariff_verdict_cubit.dart';
import 'package:app/presentation/compare/view/compare_view.dart';
import 'package:app/presentation/dashboard/cubit/generation/generation_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// PVPC versus the wholesale market, side by side, and versus what the reader
/// actually pays.
class CompareScreen extends StatelessWidget {
  const CompareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (bpContext) {
            // Started, not awaited: `load` is `@awaitNotRequired` and the
            // cubit emits its loading state at once.
            return CompareCubit(bpContext.read<PowerbillRepository>())..load();
          },
        ),
        // Its own cubit because it is a different question answered by a
        // different endpoint, and REData being down must not disturb the
        // prices beside it.
        BlocProvider(
          create: (bpContext) =>
              GenerationCubit(bpContext.read<PowerbillRepository>())..load(),
        ),
        // Its own cubit because it answers over a month rather than a day,
        // and because a contract nobody entered is not a failure of the
        // screen's own comparison.
        BlocProvider(
          create: (bpContext) => TariffVerdictCubit(
            bpContext.read<PowerbillRepository>(),
            bpContext.read<PreferencesDataSource>(),
          )..load(),
        ),
      ],
      child: const CompareView(),
    );
  }
}
