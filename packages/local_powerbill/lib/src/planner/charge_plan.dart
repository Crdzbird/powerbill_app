import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/planner/charge_slot.dart';

/// When to charge a car, and what that comes to.
///
/// Unlike everything else this app plans, a charge does not need one unbroken
/// stretch. A car can stop and start, so the cheapest way to put 40 kWh in it
/// is the cheapest *hours* of the night rather than the cheapest run of hours,
/// and those are rarely next to each other.
final class ChargePlan {
  const ChargePlan({
    required this.slots,
    required this.power,
    required this.target,
  });

  /// The stretches to charge in, in the order they happen.
  final List<ChargeSlot> slots;

  /// The charger's draw, in kW, and how much was asked for, in kWh.
  final Decimal power;
  final Decimal target;

  /// What this delivers, and what it costs.
  Decimal get energy => slots.fold(
    Decimal.zero,
    (total, slot) => total + slot.energyAt(power),
  );
  Decimal get cost =>
      slots.fold(Decimal.zero, (total, slot) => total + slot.costAt(power));

  /// Whether the deadline arrives before the car is full.
  ///
  /// Said rather than hidden. Somebody who asks for 60 kWh by six in the
  /// morning on a 3.4 kW charger cannot have it, and a plan that quietly
  /// delivered 27 and called itself done would be worse than one that says so.
  bool get isShort => energy < target;

  /// What is missing, or zero.
  Decimal get shortfall {
    final gap = target - energy;
    return gap < Decimal.zero ? Decimal.zero : gap;
  }

  /// The mean price paid across the charge, or null when nothing is planned.
  Decimal? get averagePrice {
    if (slots.isEmpty || energy == Decimal.zero) return null;
    return (cost / energy).toDecimal(scaleOnInfinitePrecision: 10);
  }
}
