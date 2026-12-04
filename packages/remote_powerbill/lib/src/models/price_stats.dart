import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';

/// Aggregates for one source over one day, from `GET /api/prices/stats`.
///
/// ## `min` / `max` / `average` are nullable, and null is not zero
///
/// When a source published nothing for the day the API sends `null` for all
/// three, and the `*_label` twins arrive empty. **Do not coalesce either to
/// `0`** — a chart showing 0 EUR/kWh for a missing day is a lie. Branch on
/// [hasData] and render an explicit "no data" state.
final class PriceStats extends Equatable {
  const PriceStats({
    this.source = '',
    this.date = '',
    this.count = 0,
    this.min,
    this.max,
    this.average,
    this.minLabel = '',
    this.maxLabel = '',
    this.averageLabel = '',
    this.withTax = const (min: null, max: null, average: null),
  });

  /// Builds [PriceStats] from the envelope's `data` object.
  factory PriceStats.fromMap(Map<String, dynamic>? json) {
    if (json == null) return const PriceStats();
    return PriceStats(
      source: json['source'] as String? ?? '',
      date: json['date'] as String? ?? '',
      count: json['count'] as int? ?? 0,
      min: _decimalOrNull(json['min']),
      max: _decimalOrNull(json['max']),
      average: _decimalOrNull(json['average']),
      minLabel: json['min_label'] as String? ?? '',
      maxLabel: json['max_label'] as String? ?? '',
      averageLabel: json['average_label'] as String? ?? '',
      withTax: (
        min: _decimalOrNull(json['min_with_tax']),
        max: _decimalOrNull(json['max_with_tax']),
        average: _decimalOrNull(json['average_with_tax']),
      ),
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
  final Decimal? average;

  /// [min], [max] and [average] rendered for the requested language, symbol
  /// and unit included. Display only, never parsed. Empty when the value
  /// beside them is null: show nothing there, not a zero.
  final String minLabel;
  final String maxLabel;
  final String averageLabel;

  /// The aggregates with tax; all null for an untaxed series, like wholesale.
  final ({Decimal? min, Decimal? max, Decimal? average}) withTax;

  /// Whether the source published anything for [date]. Gate on this.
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
  List<Object?> get props => [source, date, count, min, max, average, withTax];
}
