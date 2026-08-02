import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';

/// Aggregates for one source over one day, from `GET /api/prices/stats`.
///
/// ```json
/// {"source":"ree_pvpc","date":"2026-08-02","count":24,
///  "min":"0.009","max":"0.25224","average":"0.13208","currency":"eur"}
/// ```
///
/// ## `min` / `max` / `average` are nullable, and null is not zero
///
/// When a source published nothing for the day the API sends `null` for all
/// three. **Do not coalesce those to `0`** — a chart showing 0 EUR/kWh for a
/// missing day is a lie. Branch on [hasData] instead and render an explicit
/// "no data" state.
final class PriceStats extends Equatable {
  const PriceStats({
    this.source = '',
    this.date = '',
    this.count = 0,
    this.min,
    this.max,
    this.average,
  });

  /// Builds [PriceStats] from the envelope's `data` object.
  factory PriceStats.fromMap(Map<String, dynamic>? json) {
    if (json == null) return const PriceStats();
    return PriceStats(
      source: json['source'] as String? ?? '',
      date: json['date'] as String? ?? '',
      count: json['count'] as int? ?? 0,
      // Preserved as exact strings; null is passed through untouched so
      // "no data" stays distinguishable from a genuine 0.00000.
      min: _decimalOrNull(json['min']),
      max: _decimalOrNull(json['max']),
      average: _decimalOrNull(json['average']),
    );
  }

  /// The series these aggregates describe.
  final String source;

  /// The day, as a plain `yyyy-MM-dd` string.
  final String date;

  /// How many intervals were published. 24 for hourly, 96 for 15-minute, and
  /// 23 or 25 on the two Spanish DST days. Never assume a value.
  final int count;

  /// Cheapest interval of the day, or null when nothing was published.
  ///
  /// Can be negative on the wholesale series.
  final Decimal? min;

  /// Dearest interval of the day, or null when nothing was published.
  final Decimal? max;

  /// Time-weighted mean, or null when nothing was published.
  ///
  /// Time-weighted matters: a 15-minute series averaged row-by-row would give
  /// the wrong number for a partially published day.
  final Decimal? average;

  /// Whether the source actually published anything for [date].
  ///
  /// Gate every chart, tile and comparison on this rather than on
  /// `average ?? 0`.
  bool get hasData => average != null || min != null || max != null;

  /// The spread between dearest and cheapest, or null without data.
  Decimal? get spread {
    final low = min;
    final high = max;
    if (low == null || high == null) return null;
    return high - low;
  }

  static Decimal? _decimalOrNull(dynamic raw) {
    if (raw is String && raw.isNotEmpty) return Decimal.tryParse(raw);
    if (raw is num) return Decimal.tryParse(raw.toString());
    return null;
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [source, date, count, min, max, average];
}
