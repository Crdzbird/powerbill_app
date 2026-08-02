import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';

/// Behaviour for the generated [PowerbillEntity] row class.
///
/// Drift generates the data class from the table definition, so the domain
/// logic that used to live on a hand-written entity lives here instead. It is
/// all derived — nothing here reads the device's timezone.
extension PowerbillEntityX on PowerbillEntity {
  /// The price as an exact decimal, safe for arithmetic and comparison.
  ///
  /// The canonical value stays the string the API sent; this parses it on
  /// demand rather than storing a lossy [double].
  Decimal get value => Decimal.tryParse(amount) ?? Decimal.zero;

  /// Whether this interval's price is below zero — a real, recurring case on
  /// the wholesale series, not a data error.
  bool get isNegative => value < Decimal.zero;

  /// Whether this row holds a real interval rather than a placeholder.
  bool get isEmpty => startsAt == endsAt;

  /// Whether [instant] falls inside this interval: `startsAt <= t < endsAt`.
  ///
  /// Half-open, so back-to-back intervals never both match. Compares absolute
  /// instants, so it is correct on any device timezone and works for 15-minute
  /// rows exactly as it does for hourly ones.
  bool covers(DateTime instant) {
    final utc = instant.toUtc();
    return !utc.isBefore(startsAt) && utc.isBefore(endsAt);
  }

  /// A display range built from the pre-rendered wall-clock fields.
  ///
  /// Prefers [hourLabel] — it is what the publisher itself prints. Never
  /// derived from [startsAt], which would render in the device's zone.
  String get displayRange {
    if (hourLabel.isNotEmpty) return hourLabel;
    if (localStartTime.isEmpty && localEndTime.isEmpty) return '';
    return '$localStartTime-$localEndTime';
  }

  /// The interval's start as fractional hours, e.g. `"00:15"` -> `0.25`.
  ///
  /// Parses the pre-rendered wall-clock string purely to place a point on a
  /// chart. That is a display-string-to-pixel conversion, not timezone
  /// arithmetic: no zone is consulted and no instant is shifted.
  double get fractionalStartHour => _fractionalHour(localStartTime) ?? 0;

  /// The interval's end as fractional hours.
  ///
  /// A midnight end reads `"00:00"`, which as an x-coordinate belongs at the
  /// right-hand edge of the day (`24.0`), not back at the origin.
  double get fractionalEndHour {
    final end = _fractionalHour(localEndTime);
    if (end == null) return fractionalStartHour;
    if (end == 0 && fractionalStartHour > 0) return 24;
    return end;
  }
}

/// Decimal accessors for a day's aggregates.
///
/// Null stays null throughout: the source published nothing, which is not the
/// same as a price of zero.
extension PriceStatsEntityX on PriceStatsEntity {
  /// Cheapest interval of the day, or null when nothing was published.
  Decimal? get min => _decimalOrNull(minAmount);

  /// Dearest interval of the day, or null when nothing was published.
  Decimal? get max => _decimalOrNull(maxAmount);

  /// Time-weighted mean, or null when nothing was published.
  Decimal? get average => _decimalOrNull(averageAmount);

  /// Whether the source actually published anything for this day.
  ///
  /// Gate charts and tiles on this rather than on `average ?? 0`.
  bool get hasData => min != null || max != null || average != null;

  /// The spread between dearest and cheapest, or null without data.
  Decimal? get spread {
    final low = min;
    final high = max;
    if (low == null || high == null) return null;
    return high - low;
  }
}

Decimal? _decimalOrNull(String? raw) {
  if (raw == null || raw.isEmpty) return null;
  return Decimal.tryParse(raw);
}

double? _fractionalHour(String wallClock) {
  final parts = wallClock.split(':');
  if (parts.length < 2) return null;
  final hour = int.tryParse(parts[0]);
  final minute = int.tryParse(parts[1]);
  if (hour == null || minute == null) return null;
  return hour + minute / 60.0;
}
