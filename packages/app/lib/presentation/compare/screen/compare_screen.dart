import 'dart:async';

import 'package:app/presentation/compare/cubit/compare_cubit.dart';
import 'package:app/presentation/compare/view/compare_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// PVPC versus the wholesale market, side by side.
class CompareScreen extends StatelessWidget {
  const CompareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (bpContext) {
        final cubit = CompareCubit(bpContext.read<PowerbillRepository>());
        // Fire-and-forget: the cubit starts in its loading state.
        unawaited(cubit.load());
        return cubit;
      },
      child: const CompareView(),
    );
  }
}
