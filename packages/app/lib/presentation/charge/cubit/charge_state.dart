part of 'charge_cubit.dart';

sealed class ChargeState extends Equatable {
  const ChargeState();

  @override
  List<Object?> get props => [];
}

final class ChargeLoading extends ChargeState {
  const ChargeLoading();
}

/// Everything the screen needs, and the plan that falls out of it.
final class ChargeReady extends ChargeState {
  const ChargeReady({
    required this.intervals,
    required this.target,
    required this.power,
    required this.deadline,
    required this.now,
  });

  /// The hours that can still be charged in, in order.
  final List<PowerbillEntity> intervals;

  /// How much to put in, in kWh, and how fast, in kW.
  final Decimal target;
  final Decimal power;

  /// When it has to be done by, or null when there are no hours at all.
  final DateTime? deadline;

  /// The moment planning starts from. Held rather than read, so the plan does
  /// not change under the reader while they are adjusting the numbers.
  final DateTime now;

  /// The hours that can be a deadline: every interval's end, in order.
  List<PowerbillEntity> get deadlines => intervals;

  /// The plan itself. Recomputed on every change, which is free: it is a sort
  /// and a walk over at most two days of a cached list.
  ChargePlan get plan => intervals.chargeBy(
    deadline: deadline ?? now,
    now: now,
    target: target,
    power: power,
  );

  ChargeReady copyWith({
    Decimal? target,
    Decimal? power,
    DateTime? deadline,
  }) => ChargeReady(
    intervals: intervals,
    target: target ?? this.target,
    power: power ?? this.power,
    deadline: deadline ?? this.deadline,
    now: now,
  );

  @override
  List<Object?> get props => [intervals, target, power, deadline, now];
}
