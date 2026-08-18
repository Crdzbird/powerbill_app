import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_tax.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

class TextAmountTaxBuilder extends StatelessWidget {
  const TextAmountTaxBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        return switch (state) {
          PowerbillLoading() || PowerbillError() => TextAmountTax.shimmer(),
          PowerbillLoaded(currentPowerbill: null) => TextAmountTax.shimmer(),
          // Both figures. The server's taxed one is shown where it sent one,
          // and the pre-tax price is what the fallback works from.
          PowerbillLoaded(:final currentPowerbill) => TextAmountTax.amount(
            amount: currentPowerbill!.value,
            taxed: currentPowerbill.valueWithTax,
          ),
        };
      },
    );
  }
}
