import 'package:app/models/extensions/price_extension.dart';
import 'package:decimal/decimal.dart';
import 'package:local_powerbill/local_powerbill.dart';

/// The day's cheapest and dearest prices, with tax on them.
///
/// ## Why taxed and not raw
///
/// The dashboard writes these at the ends of the band scale, directly under a
/// headline figure that includes tax. Left raw they disagreed with it on
/// screen: a day running to `0.329` under a price of `0.359` reads as a price
/// outside its own range, which is the sort of thing that makes a reader stop
/// trusting the rest.
///
/// The server's own taxed figure is preferred per row, exactly as the
/// headline prefers it, and the arithmetic fallback only runs where there is
/// none.
///
/// ## Why the minimum is taken over the taxed values
///
/// Tax is a multiplication by a positive number, so it cannot reorder a day
/// and taking the extremes before or after gives the same rows. Taking them
/// after is still the one to write, because it does not assume the server's
/// figures are a uniform multiple of the raw ones, and on the day a reduced
/// rate applies to part of a tariff they will not be.
({Decimal low, Decimal high})? taxedRangeOf(List<PowerbillEntity> rows) {
  if (rows.isEmpty) return null;
  final taxed = rows
      .map((row) => row.valueWithTax ?? row.value.withIva)
      .toList();
  return (
    low: taxed.reduce((a, b) => a < b ? a : b),
    high: taxed.reduce((a, b) => a > b ? a : b),
  );
}
