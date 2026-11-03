import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/widgets/cheapest_today.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Shows the day's cheapest hour once there is one.
final class CheapestTodayBuilder extends StatelessWidget {
  const CheapestTodayBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        if (state is! PowerbillLoaded) return const SizedBox.shrink();
        final cheapest = state.cheapestPowerbill;
        if (cheapest == null) return const SizedBox.shrink();

        return CheapestToday(
          amount: cheapest.value,
          taxed: cheapest.valueWithTax,
          period: cheapest.displayRange,
        );
      },
    );
  }
}
