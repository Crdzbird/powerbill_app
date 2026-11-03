import 'package:app/models/extensions/price_extension.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// A price written the way the language on screen writes numbers.
///
/// ## Why not `NumberFormat` on its own
///
/// Handing a price to `intl` means handing it a `double`, and this app does
/// not round-trip prices through one: they run to five decimals, they can be
/// negative, and `0.03395` is not representable in binary floating point. So
/// the digits come from the exact [Decimal] and only the decimal separator
/// comes from `intl`. The result is a string operation on an exact value
/// rather than arithmetic on an approximation of it.
///
/// ## Why the separator matters
///
/// Spain is the app's main market and writes `0,034`. A headline reading
/// `0.034` there is the kind of detail that makes an app feel translated
/// rather than written.
///
/// The hourly list used to be worse than that: its taxed figure was built
/// from `asPrice`, which always writes a point, while the pre-tax figure
/// under it used the publisher's own label, which in Spanish writes a comma.
/// Every row showed both. Formatting the pair the same way here is what ends
/// that, and it costs the publisher's label, which carried a unit the list no
/// longer repeats anyway.
extension RoundedPrice on Decimal {
  /// This price at three decimals, with the locale's decimal separator.
  ///
  /// For a figure set large. Five decimals is what the market publishes and
  /// what the hourly list shows; at display size the last two are
  /// hundred-thousandths of a euro that nobody reads and that make the number
  /// wide enough to need shrinking to fit.
  String roundedIn(BuildContext context) =>
      asRoundedPrice.replaceFirst('.', _separator(context));

  /// This price at the five decimals it is published to, with the locale's
  /// decimal separator. For the hourly list, which is where precision belongs.
  String preciseIn(BuildContext context) =>
      asPrice.replaceFirst('.', _separator(context));

  /// This amount of money at two decimals, with the locale's separator. For
  /// what running something costs, which is euros and cents and nothing finer.
  String moneyIn(BuildContext context) =>
      toStringAsFixed(2).replaceFirst('.', _separator(context));
}

String _separator(BuildContext context) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return NumberFormat.decimalPattern(locale).symbols.DECIMAL_SEP;
}
