import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';

/// [value] at exactly [scale] decimals, written the way [locale] writes
/// numbers: its decimal separator, its grouping, its minus sign, its digits.
///
/// The digits come from the exact [Decimal] and only the punctuation from
/// `intl`, so a price is never rounded through a `double` on its way to the
/// screen. The whole part is small enough for an `int`, so `intl` groups it;
/// the fraction is copied digit for digit and only its digits are mapped.
String localizedFixed(Decimal value, int scale, String locale) {
  final format = NumberFormat.decimalPattern(locale);
  final symbols = format.symbols;
  final text = value.toStringAsFixed(scale);
  final negative = text.startsWith('-');
  final parts = (negative ? text.substring(1) : text).split('.');
  final whole = format.format(int.parse(parts.first));
  final fraction = parts.length < 2
      ? ''
      : '${symbols.DECIMAL_SEP}${_digits(parts[1], symbols.ZERO_DIGIT)}';
  final zero = !text.contains(RegExp('[1-9]'));
  final sign = negative && !zero ? symbols.MINUS_SIGN : '';
  return '$sign$whole$fraction';
}

/// [value] as a whole number in [locale], grouped the way it groups them.
String localizedWhole(num value, String locale) =>
    NumberFormat.decimalPattern(locale).format(value);

/// [value] to at most [scale] decimals in [locale], without trailing zeros,
/// so 20 reads as 20 and 20.5 as 20.5 or 20,5.
String localizedTrimmed(Decimal value, int scale, String locale) {
  final rounded = value.round(scale: scale).toString();
  final dot = rounded.indexOf('.');
  final places = dot < 0 ? 0 : rounded.length - dot - 1;
  return localizedFixed(value.round(scale: scale), places, locale);
}

String _digits(String ascii, String zeroDigit) {
  final zero = zeroDigit.codeUnitAt(0);
  if (zero == 0x30) return ascii;
  return String.fromCharCodes(ascii.codeUnits.map((c) => c - 0x30 + zero));
}
