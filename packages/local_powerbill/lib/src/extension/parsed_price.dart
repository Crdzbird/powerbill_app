import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';

/// Each row's price, parsed once and kept for as long as the row lives.
///
/// The chart, the band, the tiles and the planners all read a row's price,
/// and parsing the API's string into an exact decimal on every read made one
/// dashboard update parse the same day's prices dozens of times. Rows are
/// immutable, so the first parse stays right.
final Expando<Decimal> _parsed = Expando<Decimal>('price');

/// The price of [row] as an exact decimal, or zero when it does not parse.
Decimal parsedPrice(PowerbillEntity row) =>
    _parsed[row] ??= Decimal.tryParse(row.amount) ?? Decimal.zero;
