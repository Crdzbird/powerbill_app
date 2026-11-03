import 'package:decimal/decimal.dart';

/// Spanish VAT, as an exact decimal.
///
/// `Decimal.parse` rather than a `double` literal: 1.21 is not representable
/// in binary floating point, and multiplying a five-decimal price by an
/// approximation of 1.21 is exactly the kind of drift this app must not have.
final Decimal _iva = Decimal.parse('1.21');

/// How many decimals prices are published to.
const _priceScale = 5;

/// How many a price set at headline size carries.
const _headlineScale = 3;

/// Display formatting for prices.
///
/// Everything here starts from a [Decimal] and ends at a [String]. Prices
/// never round-trip through a [double]: they run to five decimal places, small
/// differences matter, and they can be negative.
extension PriceFormatting on Decimal {
  /// The price with VAT applied. Exact, no floating point involved.
  Decimal get withIva => this * _iva;

  /// The price this one would be before VAT.
  ///
  /// The inverse of [withIva], for the one number that arrives taxed: the
  /// price somebody chooses to be alerted at, which they pick from the taxed
  /// figure on the dashboard, and which then has to be compared against the
  /// untaxed amounts the API publishes.
  ///
  /// Division is the one operation here that can repeat forever, so it is told
  /// what to round to. Ten decimals is five more than prices are published to,
  /// which puts the rounding well below anything that could change a
  /// comparison.
  Decimal get withoutIva =>
      (this / _iva).toDecimal(scaleOnInfinitePrecision: 10);

  /// Formatted for display, e.g. `"0.20669"` or `"-0.00030"`.
  ///
  /// Negative values keep their sign. Nothing here clamps at zero: the
  /// wholesale series regularly goes below zero when Spanish solar output is
  /// high, and that is real information, not an error to hide.
  String get asPrice => toStringAsFixed(_priceScale);

  /// Three decimals, for a figure set large or used as a scale label.
  ///
  /// Five decimals is what the market publishes and what the hourly list
  /// shows. Set at display size it is false precision: the last two digits are
  /// hundred-thousandths of a euro, nobody reads them, and they make the
  /// number wide enough to need shrinking to fit. Tenths of a cent is as fine
  /// as a headline can be acted on.
  String get asRoundedPrice => toStringAsFixed(_headlineScale);
}

/// Display formatting for prices that may be absent.
extension NullablePriceFormatting on Decimal? {
  /// Formatted for display, or [placeholder] when there is no value.
  ///
  /// A null price means the source published nothing. It does **not** mean
  /// zero, so it must never be coalesced to `0` — a tile reading
  /// "0.00000 EUR/kWh" for a missing day is a lie.
  String asPriceOr(String placeholder) {
    final value = this;
    return value == null ? placeholder : value.asPrice;
  }
}

/// Display formatting for quantities that are not money.
extension QuantityFormatting on Decimal {
  /// Two decimal places, without the trailing zeros.
  ///
  /// For kWh. The charge planner buys whole minutes and rounds the last one
  /// up, so a 20 kWh target is met by a plan delivering 20.0033333333, and
  /// printing a `Decimal` prints every digit of it. Two places is finer than
  /// any charger acts on, and `Decimal` normalises away what is left, so a
  /// round number still reads as one.
  String get forDisplay => round(scale: 2).toString();
}
