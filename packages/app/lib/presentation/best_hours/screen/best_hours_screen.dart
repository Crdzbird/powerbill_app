import 'package:app/presentation/best_hours/cubit/best_hours_cubit.dart';
import 'package:app/presentation/best_hours/view/best_hours_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// "When should I run the washing machine?"
///
/// Replaces the placeholder that used to occupy this tab.
class BestHoursScreen extends StatelessWidget {
  const BestHoursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (bpContext) {
        // Started, not awaited: `load` is `@awaitNotRequired` and the
        // cubit emits its loading state at once.
        return BestHoursCubit(bpContext.read<PowerbillRepository>())..load();
      },
      child: const BestHoursView(),
    );
  }
}
