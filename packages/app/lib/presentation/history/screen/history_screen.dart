import 'dart:async';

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
        final cubit = HistoryCubit(bpContext.read<PowerbillRepository>());
        // Fire-and-forget: the cubit starts in its loading state.
        unawaited(cubit.load());
        return cubit;
      },
      child: const HistoryView(),
    );
  }
}
