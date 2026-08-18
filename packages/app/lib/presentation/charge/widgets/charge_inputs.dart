import 'package:app/presentation/charge/cubit/charge_cubit.dart';
import 'package:app/presentation/charge/widgets/charge_amount.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// How much, how fast, and by when.
class ChargeInputs extends StatelessWidget {
  const ChargeInputs({required this.state, super.key});

  final ChargeReady state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: PowerbillSpacing.space4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: PowerbillSpacing.space3,
        children: [
          ChargeAmount(
            label: context.l10n.chargeTarget,
            value: state.target,
            step: Decimal.fromInt(5),
            onChanged: (value) =>
                context.read<ChargeCubit>().change(target: value),
          ),
          ChargeAmount(
            label: context.l10n.chargePower,
            value: state.power,
            step: Decimal.parse('0.5'),
            onChanged: (value) =>
                context.read<ChargeCubit>().change(power: value),
          ),
          ChargeDeadline(state: state),
        ],
      ),
    );
  }
}
