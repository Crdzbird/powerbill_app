import 'package:app/models/extensions/future_intervals_extension.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:bloc/bloc.dart';
import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

part 'best_hours_state.dart';

/// Works out when to run an appliance.
///
/// Everything is computed from intervals already cached for the day, so
/// changing the load re-ranks instantly without touching the network.
final class BestHoursCubit extends Cubit<BestHoursState> {
  BestHoursCubit(PowerbillRepository powerbillRepository)
    : _powerbillRepository = powerbillRepository,
      super(const BestHoursLoading());

  final PowerbillRepository _powerbillRepository;

  /// Loads the day and ranks the windows for [appliance].
  @awaitNotRequired
  Future<void> load({Appliance? appliance, DateTime? now}) async {
    final chosen = appliance ?? Appliance.initial;
    emit(const BestHoursLoading());

    // The publication zone's day, not the device's.
    final today = await _powerbillRepository.currentTariffDay(now: now);
    final cached = await _powerbillRepository.recordsExist(today);

    if (!cached) {
      final result = await _powerbillRepository.fetchByDate(today);
      final error = result.$1;
      if (error != null) {
        emit(BestHoursError(error));
        return;
      }
    }

    final intervals = await _powerbillRepository.futureIntervals(
      today,
      now: now,
    );
    emit(_rank(appliance: chosen, intervals: intervals));
  }

  /// Re-ranks for a different load. Pure computation, no I/O.
  void select(Appliance appliance) {
    final loaded = state;
    if (loaded is! BestHoursLoaded) return;
    emit(_rank(appliance: appliance, intervals: loaded.intervals));
  }

  /// Falls back to the first of the five when the selected load is deleted.
  ///
  /// Otherwise the screen goes on ranking a window for something that no
  /// longer exists, with no chip selected to say so.
  void dropIfMissing(List<Appliance> available) {
    final loaded = state;
    if (loaded is! BestHoursLoaded || !loaded.appliance.isCustom) return;
    if (available.contains(loaded.appliance)) return;
    select(Appliance.initial);
  }

  BestHoursLoaded _rank({
    required Appliance appliance,
    required List<PowerbillEntity> intervals,
  }) => BestHoursLoaded(
    appliance: appliance,
    intervals: intervals,
    windows: intervals.cheapestWindows(appliance.duration),
    dearest: intervals.dearestWindow(appliance.duration),
  );
}
