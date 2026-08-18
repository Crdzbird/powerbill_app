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

    final intervals = await _intervalsFrom(today, now: now);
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

  /// The intervals still worth planning against: everything from now onward,
  /// today plus tomorrow when tomorrow has already been published.
  ///
  /// Only future intervals are kept, since recommending a 03:00 slot at 14:00
  /// is not something anybody can act on. The comparison is on absolute
  /// instants, so it is correct on any device timezone.
  ///
  /// Tomorrow is appended because Spanish prices are published a day ahead, so
  /// by the evening the useful answer is usually "03:00 tonight". The planner
  /// joins the two days only where the data is genuinely contiguous, so a
  /// missing tomorrow just shortens the search rather than inventing a window.
  Future<List<PowerbillEntity>> _intervalsFrom(
    String today, {
    DateTime? now,
  }) async {
    final instant = (now ?? DateTime.now()).toUtc();

    final rows = await _powerbillRepository.getPowerbillByDate(today);
    // A calendar increment on the tariff day itself, so it stays anchored to
    // the publication zone rather than drifting onto the device's calendar.
    final next = await _powerbillRepository.getPowerbillByDate(today.nextDay);

    return [
      ...rows,
      ...next,
    ].where((interval) => interval.endsAt.isAfter(instant)).toList();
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
