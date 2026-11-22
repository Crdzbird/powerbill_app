import 'dart:async';

import 'package:app/models/extensions/rounded_price.dart';
import 'package:app/presentation/compare/cubit/verdict/tariff_verdict_cubit.dart';
import 'package:app/presentation/compare/models/energy_contract.dart';
import 'package:app/presentation/compare/widgets/contract_draft.dart';
import 'package:app/presentation/compare/widgets/contract_fields.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Where somebody types what their own contract charges.
///
/// Two shapes, because Spanish households are on one or the other: one price
/// at all hours, or the three bands of a 2.0TD. The switch comes first, since
/// it decides how many boxes there are.
class ContractSheet extends StatefulWidget {
  const ContractSheet({super.key});

  @override
  State<ContractSheet> createState() => _ContractSheetState();
}

class _ContractSheetState extends State<ContractSheet> {
  late final _punta = TextEditingController(
    text: _initial?.punta.editableIn(context),
  );
  late final _llano = TextEditingController(
    text: _initial?.llano.editableIn(context),
  );
  late final _valle = TextEditingController(
    text: _initial?.valle.editableIn(context),
  );
  late bool _banded = !(_initial?.isFixed ?? true);

  EnergyContract? get _initial =>
      context.read<TariffVerdictCubit>().state.contract;

  @override
  void dispose() {
    _punta.dispose();
    _llano.dispose();
    _valle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final draft = _banded
        ? ContractDraft.banded(punta: _punta, llano: _llano, valle: _valle)
        : ContractDraft.flat(_punta);

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        PowerbillSpacing.space4,
        PowerbillSpacing.space4,
        PowerbillSpacing.space4,
        PowerbillSpacing.space4 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: PowerbillSpacing.space3,
        children: [
          Text(
            context.l10n.yourTariffSheetTitle,
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          ContractFields(
            punta: _punta,
            llano: _llano,
            valle: _valle,
            banded: _banded,
            onChanged: () => setState(() {}),
            onBanded: (value) => setState(() => _banded = value),
          ),
          PlatformFilledButton(
            onPressed: draft == null ? null : () => _save(context, draft),
            child: Text(context.l10n.applianceSave),
          ),
          if (_initial != null)
            PlatformTextButton(
              onPressed: () => _save(context, null),
              child: Text(context.l10n.yourTariffForget),
            ),
        ],
      ),
    );
  }

  void _save(BuildContext context, EnergyContract? contract) {
    unawaited(context.read<TariffVerdictCubit>().save(contract));
    Navigator.of(context).pop();
  }
}
