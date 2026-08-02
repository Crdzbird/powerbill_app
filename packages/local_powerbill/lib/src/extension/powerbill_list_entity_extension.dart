import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';
import 'package:local_powerbill/src/extension/powerbill_entity_extension.dart';

/// Aggregates over a day's intervals.
///
/// Everything here is driven by the rows actually present — there is no
/// assumption of 24. The wholesale series publishes 96 rows on 15-minute
/// intervals, and Spain has a genuine 23-hour day in March and a 25-hour day
/// in October.
///
/// All price arithmetic goes through [Decimal]. Prices run to five decimal
/// places and can be negative, so neither a `double` nor a `max(0, …)` is
/// safe here.
extension PowerbillListEntityExtension on List<PowerbillEntity> {
  /// The mean price, or null when there is nothing to average.
  ///
  /// Null rather than `0`: a day with no data is not a day that cost nothing.
  ///
  /// This is a plain mean over the returned rows, which is correct only while
  /// every row spans the same duration. For a mixed-resolution day prefer the
  /// backend's time-weighted `average` from `/api/prices/stats`.
  Decimal? calculateAverageAmount() {
    if (isEmpty) return null;
    final total = fold<Decimal>(Decimal.zero, (sum, bill) => sum + bill.value);
    return (total / Decimal.fromInt(length)).toDecimal(
      scaleOnInfinitePrecision: 10,
    );
  }

  /// The intervals priced above the day's mean.
  List<PowerbillEntity> filterAboveAverage() {
    final average = calculateAverageAmount();
    if (average == null) return [];
    return where((bill) => bill.value > average).toList();
  }

  /// The interval covering [instant], or null when none does.
  ///
  /// Compares absolute instants, so it is correct on a device set to Madrid,
  /// London or New York alike, and it works for 15-minute rows as readily as
  /// hourly ones.
  PowerbillEntity? currentAt(DateTime instant) {
    for (final bill in this) {
      if (bill.covers(instant)) return bill;
    }
    return null;
  }

  /// Whether any interval covers [instant].
  bool isStart(DateTime instant) => currentAt(instant) != null;

  /// Sorted chronologically by absolute start instant.
  List<PowerbillEntity> sortByStartAndEnd() {
    if (isEmpty) return [];
    return [...this]..sort((a, b) {
      final startDiff = a.startsAt.compareTo(b.startsAt);
      if (startDiff != 0) return startDiff;
      return a.endsAt.compareTo(b.endsAt);
    });
  }

  /// Sorted chronologically by absolute start instant.
  List<PowerbillEntity> sortByStart() {
    if (isEmpty) return [];
    return [...this]..sort((a, b) => a.startsAt.compareTo(b.startsAt));
  }

  /// The sum of every interval's price.
  Decimal calculateTotalAmount() =>
      fold<Decimal>(Decimal.zero, (sum, bill) => sum + bill.value);

  /// The dearest price of the day, or null when there are no rows.
  Decimal? get highestAmount {
    if (isEmpty) return null;
    return map((bill) => bill.value).reduce((a, b) => a > b ? a : b);
  }

  /// The cheapest price of the day, or null when there are no rows.
  ///
  /// Can legitimately be negative.
  Decimal? get lowestAmount {
    if (isEmpty) return null;
    return map((bill) => bill.value).reduce((a, b) => a < b ? a : b);
  }

  /// The cheapest interval of the day, or null when there are no rows.
  PowerbillEntity? get cheapestBill {
    if (isEmpty) return null;
    return reduce((a, b) => a.value <= b.value ? a : b);
  }

  /// Which series these rows came from, or null when there are none.
  ///
  /// Read off the rows themselves, which is exactly where the API's
  /// `meta.source` comes from — so this stays accurate even when the request
  /// carried no explicit `source`. Show it, so the user can tell whether they
  /// are looking at the regulated tariff or the wholesale series.
  String? get seriesSource {
    if (isEmpty) return null;
    final source = first.sourceCode;
    return source.isEmpty ? null : source;
  }

  /// The day these rows belong to, as a plain `yyyy-MM-dd` string.
  String? get seriesLocalDate {
    if (isEmpty) return null;
    final date = first.localDate;
    return date.isEmpty ? null : date;
  }

  /// The x-coordinate of the earliest interval, in fractional wall-clock
  /// hours. See `PowerbillEntityX.fractionalStartHour`.
  double minTime() {
    if (isEmpty) return 0;
    return map(
      (bill) => bill.fractionalStartHour,
    ).reduce((a, b) => a < b ? a : b);
  }

  /// The x-coordinate of the latest interval end, in fractional wall-clock
  /// hours.
  double maxTime() {
    if (isEmpty) return 0;
    return map(
      (bill) => bill.fractionalEndHour,
    ).reduce((a, b) => a > b ? a : b);
  }
}
