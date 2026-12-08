import 'package:app/models/extensions/price_extension.dart';
import 'package:decimal/decimal.dart';
import 'package:local_powerbill/local_powerbill.dart';

/// A charge priced the way the bill charges it, with tax.
///
/// Taxed per row, server figure first, the way Best hours prices its windows,
/// so the planner opened from there reads on the same basis.
extension TaxedCharge on ChargePlan {
  /// The price of the interval [slot] sits in, tax included.
  Decimal priceWithTax(ChargeSlot slot) =>
      slot.interval.valueWithTax ?? slot.interval.value.withIva;

  /// What the energy delivered in [slot] costs, tax included.
  Decimal costWithTaxOf(ChargeSlot slot) =>
      priceWithTax(slot) * slot.energyAt(power);

  /// What the whole charge costs, tax included.
  Decimal get costWithTax => slots.fold(
    Decimal.zero,
    (total, slot) => total + costWithTaxOf(slot),
  );

  /// The mean price paid across the charge, tax included, or null when
  /// nothing is planned.
  Decimal? get averageWithTax {
    if (slots.isEmpty || energy == Decimal.zero) return null;
    return (costWithTax / energy).toDecimal(scaleOnInfinitePrecision: 10);
  }
}
