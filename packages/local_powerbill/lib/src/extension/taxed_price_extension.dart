import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';

/// The price with consumer tax on it, as the server worked it out.
///
/// Its own file rather than another getter on `PowerbillEntityX`, which is at
/// the size this repository budgets for a source file. Nothing else about it
/// is separate.
extension TaxedPrice on PowerbillEntity {
  /// The taxed price, or null when the server sent none.
  ///
  /// Null rather than a fallback, so the caller decides what to do. The two
  /// ways to get null mean opposite things: a row cached before this column
  /// existed, where the client's own arithmetic is the right answer, and a
  /// wholesale row, where consumer tax does not apply and computing one would
  /// produce a figure nobody is billed.
  Decimal? get valueWithTax =>
      amountWithTax.isEmpty ? null : Decimal.tryParse(amountWithTax);
}
