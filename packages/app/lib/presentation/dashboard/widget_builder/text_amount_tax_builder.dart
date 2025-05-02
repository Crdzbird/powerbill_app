import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:power_bill/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:power_bill/presentation/dashboard/widgets/text_amount_tax.dart';

class TextAmountTaxBuilder extends StatelessWidget {
  const TextAmountTaxBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PowerbillCubit, PowerbillState>(
      builder: (bContext, state) {
        return switch (state) {
          PowerbillLoading() || PowerbillError() => TextAmountTax.shimmer(),
          PowerbillLoaded() => TextAmountTax.amount(
            amount: state.currentPowerbill.ivaAmount,
            currency: state.currentPowerbill.currency,
          ),
        };
      },
    );
  }
}
