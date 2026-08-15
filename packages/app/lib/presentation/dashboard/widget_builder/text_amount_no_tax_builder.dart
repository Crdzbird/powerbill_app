import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:app/presentation/dashboard/widgets/text_amount_no_tax.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

class TextAmountNoTaxBuilder extends StatelessWidget {
  const TextAmountNoTaxBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        return switch (state) {
          PowerbillLoading() || PowerbillError() => TextAmountNoTax.shimmer(),
          // No covering interval means nothing has been ingested for right
          // now; the shimmer says "unknown" rather than inventing a price.
          PowerbillLoaded(currentPowerbill: null) => TextAmountNoTax.shimmer(),
          PowerbillLoaded(:final currentPowerbill) => TextAmountNoTax.amount(
            label: currentPowerbill?.amountLabel ?? '',
            amount: currentPowerbill!.value,
          ),
        };
      },
    );
  }
}
