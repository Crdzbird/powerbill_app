import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';
import 'package:local_powerbill/src/extension/powerbill_entity_extension.dart';
import 'package:local_powerbill/src/planner/price_alert.dart';
import 'package:local_powerbill/src/planner/price_window.dart';
import 'package:local_powerbill/src/planner/price_window_planner.dart';
import 'package:local_powerbill/src/planner/threshold_alert.dart';

/// Works out which alerts a day's prices deserve.
extension PriceAlertPlanner on List<PowerbillEntity> {
  /// Alerts still ahead of [now], soonest first.
  ///
  /// Everything already past is dropped rather than fired late: a notification
  /// that the cheapest hour started forty minutes ago is worse than silence,
  /// because it reads as the app being wrong rather than as the app being
  /// quiet.
  ///
  /// [block] is how long "a longer load" means, and matches the two hours the
  /// Best hours screen defaults to. [spikeRatio] is how much of a rise counts
  /// as sharp; at 1.5 a price has to climb by half again before anyone is told,
  /// which keeps the alert rare enough to be worth reading.
  ///
  /// [below] is a price somebody asked to hear about, already in whatever
  /// terms the published amounts are in. Null means nobody asked, which is the
  /// default and produces no alert of that kind at all.
  List<PriceAlert> alertsAfter(
    DateTime now, {
    Duration block = const Duration(hours: 2),
    double spikeRatio = 1.5,
    Decimal? below,
  }) {
    if (isEmpty) return const [];
    final utc = now.toUtc();
    final alerts = <PriceAlert>[];

    final hour = cheapestWindow(const Duration(hours: 1));
    if (hour != null && hour.startsAt.isAfter(utc)) {
      alerts.add(
        PriceAlert(
          kind: PriceAlertKind.cheapestHour,
          at: hour.startsAt,
          window: hour,
        ),
      );
    }

    // Only when it is a different moment. The cheapest hour often opens the
    // cheapest block, and two notifications in the same second for the same
    // advice is how an app gets its notifications switched off.
    final block0 = cheapestWindow(block);
    if (block0 != null &&
        block0.startsAt.isAfter(utc) &&
        block0.startsAt != hour?.startsAt) {
      alerts.add(
        PriceAlert(
          kind: PriceAlertKind.cheapestWindow,
          at: block0.startsAt,
          window: block0,
        ),
      );
    }

    if (_spike(utc, spikeRatio) case final spike?) alerts.add(spike);
    if (belowThreshold(utc, below) case final cheap?) alerts.add(cheap);

    return alerts..sort((a, b) => a.at.compareTo(b.at));
  }

  /// The first sharp rise still ahead, announced as it becomes the next hour.
  PriceAlert? _spike(DateTime utc, double ratio) {
    final sorted = [...this]..sort((a, b) => a.startsAt.compareTo(b.startsAt));
    final threshold = Decimal.parse(ratio.toString());

    for (var i = 0; i + 1 < sorted.length; i++) {
      final from = sorted[i];
      final to = sorted[i + 1];
      // A rise from zero or below is not a ratio, and free power becoming
      // cheap power is not news.
      if (from.value <= Decimal.zero) continue;
      // Multiplied rather than divided. `to / from` is a Rational, and asking
      // a repeating one like 0.28/0.30 for a Decimal throws unless it is told
      // what to round to. Multiplication is exact and needs no rounding
      // policy, so the comparison stays honest at any number of decimals.
      if (to.value < from.value * threshold) continue;
      // Fired at the start of the interval before it, so the warning arrives
      // with an hour left to do something about it.
      if (!from.startsAt.isAfter(utc)) continue;
      return PriceAlert(
        kind: PriceAlertKind.priceSpike,
        at: from.startsAt,
        window: PriceWindow([to]),
      );
    }
    return null;
  }
}
