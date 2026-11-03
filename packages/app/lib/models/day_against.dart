import 'package:app/models/extensions/price_extension.dart';
import 'package:decimal/decimal.dart';
import 'package:local_powerbill/local_powerbill.dart';

/// A day's average with tax, and how it moves against another day's.
typedef DayComparison = ({Decimal average, int? percent});

/// The taxed average of [rows], or null for an empty day.
///
/// Taxed per row the way the headline is, server figure first, so a day's
/// average lands on the same footing as the price shown above it.
Decimal? taxedAverageOf(List<PowerbillEntity> rows) {
  if (rows.isEmpty) return null;
  final total = rows
      .map((row) => row.valueWithTax ?? row.value.withIva)
      .reduce((a, b) => a + b);
  return (total / Decimal.fromInt(rows.length)).toDecimal(
    scaleOnInfinitePrecision: 6,
  );
}

/// [next]'s taxed average, and the percentage it sits above or below [today].
///
/// The percentage is null when [today] averages zero or less, which the
/// wholesale series does on a sunny spring day. A change measured against
/// nothing, or against a negative, has no sign anyone could read correctly,
/// so the caller says something else instead.
DayComparison? compareDays(
  List<PowerbillEntity> today,
  List<PowerbillEntity> next,
) {
  final base = taxedAverageOf(today);
  final average = taxedAverageOf(next);
  if (average == null) return null;
  if (base == null || base <= Decimal.zero) {
    return (average: average, percent: null);
  }
  final change = (average - base).toDouble() / base.toDouble() * 100;
  return (average: average, percent: change.round());
}
