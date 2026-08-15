import 'dart:async';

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
        final cubit = BestHoursCubit(bpContext.read<PowerbillRepository>());
        // Fire-and-forget: the cubit starts in its loading state.
        unawaited(cubit.load());
        return cubit;
      },
      child: const BestHoursView(),
    );
  }
}
