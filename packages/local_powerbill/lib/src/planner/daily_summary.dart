import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';
import 'package:local_powerbill/src/extension/powerbill_list_entity_extension.dart';

/// What one tariff day looked like, rolled up from its intervals.
final class DailySummary {
  const DailySummary({
    required this.localDate,
    required this.intervals,
    required this.average,
    required this.lowest,
    required this.highest,
  });

  /// Rolls a day's intervals into a summary.
  factory DailySummary.from(String localDate, List<PowerbillEntity> rows) {
    return DailySummary(
      localDate: localDate,
      intervals: rows.length,
      average: rows.calculateAverageAmount(),
      lowest: rows.lowestAmount,
      highest: rows.highestAmount,
    );
  }

  /// The tariff day, as `yyyy-MM-dd`.
  final String localDate;

  /// How many intervals were published.
  ///
  /// 24 hourly, 96 on the 15-minute wholesale series, and 23 or 25 on the two
  /// Spanish DST days. Never assume a value.
  final int intervals;

  /// The day's mean price, or null when nothing was published.
  ///
  /// Null rather than zero: a day with no data is not a day that cost nothing.
  final Decimal? average;

  /// The cheapest interval's price. Can be negative.
  final Decimal? lowest;

  /// The dearest interval's price.
  final Decimal? highest;

  /// Whether this day has anything to show.
  bool get hasData => intervals > 0 && average != null;

  /// Whether any interval that day went below zero.
  bool get hasNegativePrice => lowest != null && lowest! < Decimal.zero;
}

/// Rolls intervals up by tariff day.
extension PowerbillDailySummaries on List<PowerbillEntity> {
  /// Groups by `local_date` — the day the API itself assigned each row.
  ///
  /// Grouping on the pre-rendered date rather than on `startsAt` is what keeps
  /// a day's rows together on a device in any timezone.
  Map<String, List<PowerbillEntity>> groupByLocalDate() {
    final grouped = <String, List<PowerbillEntity>>{};
    for (final row in this) {
      grouped.putIfAbsent(row.localDate, () => []).add(row);
    }
    return grouped;
  }

  /// One [DailySummary] per tariff day, oldest first.
  List<DailySummary> dailySummaries() {
    final grouped = groupByLocalDate();
    final days = grouped.keys.toList()..sort();
    return [
      for (final day in days) DailySummary.from(day, grouped[day]!),
    ];
  }
}
