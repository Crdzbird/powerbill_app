import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';
import 'package:local_powerbill/src/extension/powerbill_entity_extension.dart';

/// A contiguous run of intervals — a candidate slot to run an appliance in.
///
/// Built only from adjacent intervals (`previous.endsAt == next.startsAt`), so
/// a window never silently spans a gap in the published data.
final class PriceWindow {
  const PriceWindow(this.intervals);

  /// The intervals making up this window, in chronological order.
  final List<PowerbillEntity> intervals;

  /// Absolute instant the window opens.
  DateTime get startsAt => intervals.first.startsAt;

  /// Absolute instant the window closes.
  DateTime get endsAt => intervals.last.endsAt;

  /// How long the window actually runs for.
  ///
  /// May exceed the requested duration when the requested length is not a
  /// whole number of intervals — the window is reported, and priced, over the
  /// span it really covers rather than a span that was asked for.
  Duration get span => endsAt.difference(startsAt);

  /// Wall-clock start in the publication zone, e.g. `"03:00"`. Print as-is.
  ///
  /// Taken from the interval's pre-rendered field. Deriving it from [startsAt]
  /// would render in the device's zone, which is wrong outside Madrid.
  String get startLabel => intervals.first.localStartTime;

  /// Wall-clock end in the publication zone, e.g. `"05:00"`. Print as-is.
  String get endLabel => intervals.last.localEndTime;

  /// The tariff day this window belongs to.
  String get localDate => intervals.first.localDate;

  /// Whether any interval in the window is priced below zero.
  bool get hasNegativePrice => intervals.any((i) => i.isNegative);

  /// The time-weighted mean price across the window.
  ///
  /// Weighted by each interval's own duration, so a window mixing hourly and
  /// 15-minute rows — or one landing on a DST boundary — is still averaged
  /// correctly. A plain mean over the rows would over-weight the short ones.
  Decimal get averagePrice => averageOf((interval) => interval.value);

  /// The time-weighted mean of [price] across the window, so a caller can
  /// average the taxed price the same way [averagePrice] averages the raw one.
  Decimal averageOf(Decimal Function(PowerbillEntity) price) {
    var weighted = Decimal.zero;
    var minutes = 0;
    for (final interval in intervals) {
      final length = interval.endsAt.difference(interval.startsAt).inMinutes;
      weighted += price(interval) * Decimal.fromInt(length);
      minutes += length;
    }
    if (minutes == 0) return Decimal.zero;
    return (weighted / Decimal.fromInt(minutes)).toDecimal(
      scaleOnInfinitePrecision: 10,
    );
  }

  /// What running a [watts] load for the whole window would cost.
  ///
  /// `price(EUR/kWh) x watts x minutes / 60000`, evaluated exactly and rounded
  /// only at the end. Negative intervals subtract, which is correct: on the
  /// wholesale series they really do pay you.
  Decimal costFor(int watts) => costOf(watts, (interval) => interval.value);

  /// What running a [watts] load for the whole window would cost at [price],
  /// worked out the same way as [costFor].
  Decimal costOf(int watts, Decimal Function(PowerbillEntity) price) {
    var total = Decimal.zero;
    for (final interval in intervals) {
      final length = interval.endsAt.difference(interval.startsAt).inMinutes;
      total += price(interval) * Decimal.fromInt(watts * length);
    }
    return (total / Decimal.fromInt(60000)).toDecimal(
      scaleOnInfinitePrecision: 6,
    );
  }

  /// Whether this window overlaps [other] in time.
  bool overlaps(PriceWindow other) =>
      startsAt.isBefore(other.endsAt) && other.startsAt.isBefore(endsAt);
}
