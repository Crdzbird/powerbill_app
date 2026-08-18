import 'package:decimal/decimal.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';
import 'package:local_powerbill/src/extension/powerbill_entity_extension.dart';

/// One stretch of charging, inside one priced interval.
///
/// [minutes] can be shorter than the interval. The last slot of a plan usually
/// is: a car needing 11 kWh at 3.4 kW stops partway through the fourth hour,
/// and charging it for the whole hour would both overstate the cost and claim
/// energy nobody asked for.
final class ChargeSlot {
  const ChargeSlot({required this.interval, required this.minutes});

  /// The priced interval this sits in.
  final PowerbillEntity interval;

  /// How much of it is used.
  final int minutes;

  /// Whether only part of the interval is used.
  bool get isPartial =>
      minutes < interval.endsAt.difference(interval.startsAt).inMinutes;

  /// The energy delivered here, in kWh, at [power] kW.
  Decimal energyAt(Decimal power) =>
      (power * Decimal.fromInt(minutes) / Decimal.fromInt(60)).toDecimal(
        scaleOnInfinitePrecision: 10,
      );

  /// What that energy costs at this interval's price.
  Decimal costAt(Decimal power) => interval.value * energyAt(power);
}
