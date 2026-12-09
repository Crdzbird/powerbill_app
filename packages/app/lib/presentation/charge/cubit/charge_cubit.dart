import 'package:app/models/extensions/future_intervals_extension.dart';
import 'package:app/presentation/app/closed_guard.dart';
import 'package:bloc/bloc.dart';
import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

part 'charge_state.dart';

/// Works out when to charge a car, and what that comes to.
///
/// The deadline is chosen from the intervals themselves rather than from a
/// clock picker. Every one of them carries a wall clock the publisher already
/// rendered in its own zone, so picking one means no timezone arithmetic
/// anywhere and no way to ask for a moment the day does not contain.
final class ChargeCubit extends Cubit<ChargeState>
    with ClosedGuard<ChargeState> {
  ChargeCubit(this._repository) : super(const ChargeLoading());

  /// What a common home charger draws, and roughly a small car's battery.
  static final Decimal defaultPower = Decimal.parse('3.4');
  static final Decimal defaultTarget = Decimal.parse('20');

  final PowerbillRepository _repository;

  /// Loads the hours that can still be charged in.
  @awaitNotRequired
  Future<void> load({DateTime? now}) async {
    emit(const ChargeLoading());
    final today = await _repository.currentTariffDay(now: now);
    final intervals = await _repository.futureIntervals(today, now: now);

    emit(
      ChargeReady(
        intervals: intervals,
        target: defaultTarget,
        power: defaultPower,
        // The last hour there is, so the first plan uses everything available
        // and somebody who needs it sooner pulls the deadline back.
        deadline: intervals.isEmpty ? null : intervals.last.endsAt,
        now: (now ?? DateTime.now()).toUtc(),
      ),
    );
  }

  /// Changes what is being asked for, and replans.
  void change({Decimal? target, Decimal? power, DateTime? deadline}) {
    final ready = state;
    if (ready is! ChargeReady) return;
    emit(
      ready.copyWith(target: target, power: power, deadline: deadline),
    );
  }
}
