import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:power_bill/presentation/dashboard/widgets/text_amount_no_tax.dart';

class TextAmountNoTaxBuilder extends StatelessWidget {
  const TextAmountNoTaxBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        return switch (state) {
          PowerbillLoading() || PowerbillError() => TextAmountNoTax.shimmer(),
          PowerbillLoaded() => TextAmountNoTax.amount(
            amount: state.currentPowerbill.amount,
            currency: state.currentPowerbill.currency,
          ),
        };
      },
    );
  }
}
