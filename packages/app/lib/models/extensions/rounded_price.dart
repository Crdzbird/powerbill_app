import 'package:app/models/localized_number.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// A price or amount written the way the language on screen writes numbers.
///
/// Every figure the app shows goes through here or through
/// `localizedFixed`, so `0,034` in Spanish, `0.034` in English and
/// `-0,034` with the right minus sign in Swedish come from one place. The
/// digits come from the exact [Decimal] and never from a `double`.
extension RoundedPrice on Decimal {
  /// This price at three decimals. For a figure set large, where the last two
  /// published decimals are hundred-thousandths of a euro nobody reads.
  String roundedIn(BuildContext context) => fixedIn(context, 3);

  /// This price at the five decimals it is published to. For the hourly list
  /// and anywhere else precision belongs.
  String preciseIn(BuildContext context) => fixedIn(context, 5);

  /// This amount of money at two decimals, euros and cents.
  String moneyIn(BuildContext context) => fixedIn(context, 2);

  /// This quantity, kWh for instance, to at most two decimals without the
  /// trailing zeros, so a round target still reads as one.
  String quantityIn(BuildContext context) =>
      localizedTrimmed(this, 2, localeTagOf(context));

  /// This value with every digit it has, the way somebody would type it:
  /// the locale's decimal separator and no grouping. For prefilling a field
  /// that reads either separator back.
  String editableIn(BuildContext context) => toString().replaceFirst(
    '.',
    NumberFormat.decimalPattern(localeTagOf(context)).symbols.DECIMAL_SEP,
  );

  /// This value at exactly [scale] decimals.
  String fixedIn(BuildContext context, int scale) =>
      localizedFixed(this, scale, localeTagOf(context));
}

/// The locale on screen, as `intl` wants it.
String localeTagOf(BuildContext context) =>
    Localizations.localeOf(context).toLanguageTag();
