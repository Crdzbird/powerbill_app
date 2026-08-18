import 'package:app/presentation/compare/models/energy_contract.dart';
import 'package:decimal/decimal.dart';
import 'package:material_ui/material_ui.dart';

/// Turning what has been typed into a contract, or into nothing yet.
///
/// Null is what disables Save, so one rule decides both whether the sheet can
/// be saved and what it saves.
abstract final class ContractDraft {
  /// One price at every hour.
  static EnergyContract? flat(TextEditingController field) {
    final price = price_(field);
    return price == null ? null : EnergyContract.fixed(price);
  }

  /// The three bands of a 2.0TD. All three or nothing: two thirds of a
  /// contract would compare the missing band against zero.
  static EnergyContract? banded({
    required TextEditingController punta,
    required TextEditingController llano,
    required TextEditingController valle,
  }) {
    final peak = price_(punta);
    final mid = price_(llano);
    final low = price_(valle);
    if (peak == null || mid == null || low == null) return null;
    return EnergyContract(punta: peak, llano: mid, valle: low);
  }

  /// A positive price, or null.
  ///
  /// Prices before tax, like everything the API publishes, so the comparison
  /// is like for like. Zero is refused: a contract at zero would compare as
  /// free power and report an enormous saving. A comma is accepted as the
  /// decimal mark, because that is what a Spanish keyboard offers and what
  /// the bill prints.
  static Decimal? price_(TextEditingController field) {
    final value = Decimal.tryParse(field.text.trim().replaceAll(',', '.'));
    return (value == null || value <= Decimal.zero) ? null : value;
  }
}
