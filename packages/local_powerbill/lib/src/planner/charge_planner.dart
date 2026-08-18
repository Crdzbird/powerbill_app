import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';
import 'package:local_powerbill/src/extension/powerbill_entity_extension.dart';
import 'package:local_powerbill/src/planner/charge_plan.dart';
import 'package:local_powerbill/src/planner/charge_slot.dart';

/// Picking the hours to charge in.
extension ChargePlanner on List<PowerbillEntity> {
  /// The cheapest way to put [target] kWh in at [power] kW before [deadline].
  ///
  /// The cheapest intervals are taken first and then put back in time order,
  /// which is the whole point: they do not have to touch. Only intervals that
  /// finish by the deadline and have not already started are candidates, since
  /// a plan you cannot act on is not a plan.
  ChargePlan chargeBy({
    required DateTime deadline,
    required DateTime now,
    required Decimal target,
    required Decimal power,
  }) {
    final empty = ChargePlan(slots: const [], power: power, target: target);
    if (power <= Decimal.zero || target <= Decimal.zero) return empty;

    final until = deadline.toUtc();
    final from = now.toUtc();
    final candidates =
        [
          for (final interval in this)
            if (!interval.endsAt.isAfter(until) &&
                interval.endsAt.isAfter(from) &&
                !interval.startsAt.isBefore(from))
              interval,
        ]..sort((a, b) {
          final byPrice = a.value.compareTo(b.value);
          // Ties broken by time, so the same day always plans the same way and
          // an earlier hour is preferred when the price is identical.
          return byPrice != 0 ? byPrice : a.startsAt.compareTo(b.startsAt);
        });

    final chosen = <ChargeSlot>[];
    var delivered = Decimal.zero;
    for (final interval in candidates) {
      if (delivered >= target) break;
      final whole = interval.endsAt.difference(interval.startsAt).inMinutes;
      final needed = _minutesFor(target - delivered, power);
      final minutes = needed < whole ? needed : whole;
      if (minutes <= 0) continue;
      final slot = ChargeSlot(interval: interval, minutes: minutes);
      delivered += slot.energyAt(power);
      chosen.add(slot);
    }

    chosen.sort((a, b) => a.interval.startsAt.compareTo(b.interval.startsAt));
    return ChargePlan(slots: chosen, power: power, target: target);
  }

  /// Minutes at [power] kW to deliver [energy] kWh, rounded up.
  ///
  /// Up, because a charge that stops a minute early has not delivered what was
  /// asked for. The rounding is at most one minute of overshoot.
  int _minutesFor(Decimal energy, Decimal power) {
    final exact = (energy * Decimal.fromInt(60) / power).toDecimal(
      scaleOnInfinitePrecision: 10,
    );
    return exact.ceil().toBigInt().toInt();
  }
}
