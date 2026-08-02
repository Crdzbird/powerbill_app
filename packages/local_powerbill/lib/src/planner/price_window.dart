import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';
import 'package:local_powerbill/src/extension/powerbill_entity_extension.dart';
import 'package:local_powerbill/src/extension/powerbill_list_entity_extension.dart';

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
  Decimal get averagePrice {
    var weighted = Decimal.zero;
    var minutes = 0;
    for (final interval in intervals) {
      final length = interval.endsAt.difference(interval.startsAt).inMinutes;
      weighted += interval.value * Decimal.fromInt(length);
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
  Decimal costFor(int watts) {
    var total = Decimal.zero;
    for (final interval in intervals) {
      final length = interval.endsAt.difference(interval.startsAt).inMinutes;
      total += interval.value * Decimal.fromInt(watts * length);
    }
    return (total / Decimal.fromInt(60000)).toDecimal(
      scaleOnInfinitePrecision: 6,
    );
  }

  /// Whether this window overlaps [other] in time.
  bool overlaps(PriceWindow other) =>
      startsAt.isBefore(other.endsAt) && other.startsAt.isBefore(endsAt);
}

/// Finds the cheapest times to run something.
extension PowerbillWindowPlanner on List<PowerbillEntity> {
  /// The cheapest non-overlapping windows lasting at least [minimum].
  ///
  /// Returns up to [take] options, cheapest first, ranked by time-weighted
  /// average price. Options never overlap each other, so "the next three
  /// choices" are genuinely distinct slots rather than the same trough shifted
  /// by one interval.
  ///
  /// Nothing here assumes an interval length or a row count: it walks whatever
  /// was published, which is what makes it work for the 96-row 15-minute
  /// wholesale series and the 23- and 25-hour Spanish DST days alike.
  ///
  /// Pass today's rows concatenated with tomorrow's to let a window run past
  /// midnight — the contiguity check joins them only if the data really is
  /// continuous.
  List<PriceWindow> cheapestWindows(Duration minimum, {int take = 3}) {
    if (isEmpty || minimum <= Duration.zero || take <= 0) return [];

    final sorted = sortByStart();
    final candidates = <PriceWindow>[];

    for (var start = 0; start < sorted.length; start++) {
      var covered = Duration.zero;
      for (var end = start; end < sorted.length; end++) {
        // Only extend across intervals that actually touch.
        if (end > start && sorted[end].startsAt != sorted[end - 1].endsAt) {
          break;
        }
        covered += sorted[end].endsAt.difference(sorted[end].startsAt);
        if (covered >= minimum) {
          candidates.add(PriceWindow(sorted.sublist(start, end + 1)));
          break;
        }
      }
    }

    candidates.sort((a, b) => a.averagePrice.compareTo(b.averagePrice));

    final chosen = <PriceWindow>[];
    for (final candidate in candidates) {
      if (chosen.length == take) break;
      if (chosen.any(candidate.overlaps)) continue;
      chosen.add(candidate);
    }
    return chosen;
  }

  /// The single cheapest window of at least [minimum], or null if the day is
  /// too short — or too fragmented — to contain one.
  PriceWindow? cheapestWindow(Duration minimum) {
    final windows = cheapestWindows(minimum, take: 1);
    return windows.isEmpty ? null : windows.first;
  }

  /// The dearest window of at least [minimum], for "you would have paid X
  /// instead" comparisons.
  PriceWindow? dearestWindow(Duration minimum) {
    if (isEmpty || minimum <= Duration.zero) return null;

    final sorted = sortByStart();
    PriceWindow? worst;
    for (var start = 0; start < sorted.length; start++) {
      var covered = Duration.zero;
      for (var end = start; end < sorted.length; end++) {
        if (end > start && sorted[end].startsAt != sorted[end - 1].endsAt) {
          break;
        }
        covered += sorted[end].endsAt.difference(sorted[end].startsAt);
        if (covered >= minimum) {
          final window = PriceWindow(sorted.sublist(start, end + 1));
          if (worst == null || window.averagePrice > worst.averagePrice) {
            worst = window;
          }
          break;
        }
      }
    }
    return worst;
  }
}
