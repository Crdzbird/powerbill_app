import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The boxes a contract is typed into: one or three, by the switch.
class ContractFields extends StatelessWidget {
  const ContractFields({
    required this.punta,
    required this.llano,
    required this.valle,
    required this.banded,
    required this.onChanged,
    required this.onBanded,
    super.key,
  });

  final TextEditingController punta;
  final TextEditingController llano;
  final TextEditingController valle;

  /// Whether this is a 2.0TD with three bands rather than one flat price.
  final bool banded;

  final VoidCallback onChanged;
  final ValueChanged<bool> onBanded;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          title: Text(
            context.l10n.yourTariffBanded,
            style: context.textTheme.bodyMedium,
          ),
          subtitle: Text(
            context.l10n.yourTariffBandedHint,
            style: context.textTheme.labelSmall,
          ),
          value: banded,
          onChanged: onBanded,
          applyCupertinoTheme: context.isApple,
        ),
        _Price(
          field: punta,
          onChanged: onChanged,
          // The single box is not a band, so it is not called one.
          label: banded
              ? context.l10n.yourTariffPunta
              : context.l10n.yourTariffFlat,
        ),
        if (banded) ...[
          const SizedBox(height: PowerbillSpacing.space3),
          _Price(
            field: llano,
            onChanged: onChanged,
            label: context.l10n.yourTariffLlano,
          ),
          const SizedBox(height: PowerbillSpacing.space3),
          _Price(
            field: valle,
            onChanged: onChanged,
            label: context.l10n.yourTariffValle,
          ),
        ],
      ],
    );
  }
}

/// One price in EUR per kWh, before tax.
class _Price extends StatelessWidget {
  const _Price({
    required this.field,
    required this.label,
    required this.onChanged,
  });

  final TextEditingController field;
  final String label;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: field,
      onChanged: (_) => onChanged(),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        helperText: context.l10n.yourTariffBeforeTax,
      ),
    );
  }
}
