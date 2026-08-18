import 'package:app/presentation/charge/cubit/charge_cubit.dart';
import 'package:app/presentation/charge/view/charge_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// "Charge the car by seven, as cheaply as possible."
class ChargeScreen extends StatelessWidget {
  const ChargeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (bpContext) {
        // Started, not awaited: `load` is `@awaitNotRequired` and the cubit
        // emits its loading state at once.
        return ChargeCubit(bpContext.read<PowerbillRepository>())..load();
      },
      child: const ChargeView(),
    );
  }
}
