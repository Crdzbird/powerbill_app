import 'package:app/presentation/history/cubit/history_cubit.dart';
import 'package:app/presentation/history/view/history_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Browsable price history — replaces the date picker that used to be the
/// only way into past days.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (bpContext) {
        // Started, not awaited: `load` is `@awaitNotRequired` and the
        // cubit emits its loading state at once.
        return HistoryCubit(bpContext.read<PowerbillRepository>())..load();
      },
      child: const HistoryView(),
    );
  }
}
