import 'package:app/models/extensions/price_extension.dart';
import 'package:decimal/decimal.dart';
import 'package:local_powerbill/local_powerbill.dart';

/// A slot priced the way the bill charges it, with tax.
///
/// Taxed per row, server figure first, the same footing as the headline
/// price on the dashboard, so a slot never reads cheaper than the hour it
/// starts in.
extension TaxedWindow on PriceWindow {
  /// The time-weighted mean price across the slot, tax included.
  Decimal get averageWithTax => averageOf(_taxed);

  /// What running a [watts] load for the whole slot costs, tax included.
  Decimal costWithTaxFor(int watts) => costOf(watts, _taxed);
}

Decimal _taxed(PowerbillEntity row) => row.valueWithTax ?? row.value.withIva;
