import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';
import 'package:local_powerbill/src/extension/powerbill_list_entity_extension.dart';
import 'package:local_powerbill/src/planner/price_window.dart';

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

    final ranked = [
      for (final candidate in candidates)
        (window: candidate, average: candidate.averagePrice),
    ]..sort((a, b) => a.average.compareTo(b.average));

    final chosen = <PriceWindow>[];
    for (final candidate in ranked) {
      if (chosen.length == take) break;
      if (chosen.any(candidate.window.overlaps)) continue;
      chosen.add(candidate.window);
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
    Decimal? worstAverage;
    for (var start = 0; start < sorted.length; start++) {
      var covered = Duration.zero;
      for (var end = start; end < sorted.length; end++) {
        if (end > start && sorted[end].startsAt != sorted[end - 1].endsAt) {
          break;
        }
        covered += sorted[end].endsAt.difference(sorted[end].startsAt);
        if (covered >= minimum) {
          final window = PriceWindow(sorted.sublist(start, end + 1));
          final average = window.averagePrice;
          if (worstAverage == null || average > worstAverage) {
            worst = window;
            worstAverage = average;
          }
          break;
        }
      }
    }
    return worst;
  }
}
