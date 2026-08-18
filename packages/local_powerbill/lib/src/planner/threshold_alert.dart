import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';
import 'package:local_powerbill/src/extension/powerbill_entity_extension.dart';
import 'package:local_powerbill/src/planner/price_alert.dart';
import 'package:local_powerbill/src/planner/price_window.dart';

/// The alert for a price somebody chose to watch for.
///
/// Its own file rather than another method on the planner, which is already at
/// the size this repository budgets for a source file. Nothing else about it
/// is separate: `alertsAfter` calls this and returns whatever comes back.
extension ThresholdAlert on List<PowerbillEntity> {
  /// The next stretch of the day priced at or under [limit], if there is one.
  ///
  /// A stretch rather than a single interval, so the notification can say how
  /// long the price stays down. "Under 0.15 until 06:00" is worth getting out
  /// of a chair for in a way that "under 0.15 now" is not.
  ///
  /// Announced only where a stretch opens. A cheap interval in the middle of
  /// an already cheap run is not the moment the price came down, and saying so
  /// two hours late reads as the app being wrong rather than as the app being
  /// quiet. Null when no limit is set, which is everyone who has not chosen
  /// one.
  PriceAlert? belowThreshold(DateTime now, Decimal? limit) {
    if (limit == null || isEmpty) return null;
    final utc = now.toUtc();
    final sorted = [...this]..sort((a, b) => a.startsAt.compareTo(b.startsAt));

    for (var index = 0; index < sorted.length; index++) {
      final row = sorted[index];
      if (row.value > limit) continue;
      if (_continues(sorted, index, limit)) continue;
      if (!row.startsAt.isAfter(utc)) continue;
      return PriceAlert(
        kind: PriceAlertKind.belowThreshold,
        at: row.startsAt,
        window: PriceWindow(_runFrom(sorted, index, limit)),
      );
    }
    return null;
  }

  /// Whether the interval at [index] carries on a run that was already under
  /// [limit], rather than opening one.
  bool _continues(List<PowerbillEntity> sorted, int index, Decimal limit) {
    if (index == 0) return false;
    final previous = sorted[index - 1];
    return previous.value <= limit && previous.endsAt == sorted[index].startsAt;
  }

  /// The contiguous run from [start] that stays at or under [limit].
  ///
  /// Adjacency is checked rather than assumed, so a gap in the published day
  /// is never reported as one long cheap stretch.
  List<PowerbillEntity> _runFrom(
    List<PowerbillEntity> sorted,
    int start,
    Decimal limit,
  ) {
    final run = [sorted[start]];
    for (var next = start + 1; next < sorted.length; next++) {
      if (sorted[next].value > limit) break;
      if (sorted[next].startsAt != run.last.endsAt) break;
      run.add(sorted[next]);
    }
    return run;
  }
}
