import 'package:app/presentation/best_hours/models/appliance_preset.dart';
import 'package:bloc/bloc.dart';
import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

part 'best_hours_state.dart';

/// Works out when to run an appliance.
///
/// Everything here is computed from intervals already cached for the day, so
/// changing the selected load re-ranks instantly without touching the network.
final class BestHoursCubit extends Cubit<BestHoursState> {
  BestHoursCubit(PowerbillRepository powerbillRepository)
    : _powerbillRepository = powerbillRepository,
      super(const BestHoursLoading());

  final PowerbillRepository _powerbillRepository;

  /// Loads the day and ranks the windows for [preset].
  @awaitNotRequired
  Future<void> load({
    AppliancePreset preset = AppliancePreset.initial,
    DateTime? now,
  }) async {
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
    emit(_rank(preset: preset, intervals: intervals));
  }

  /// Re-ranks for a different load. Pure computation — no I/O.
  void selectPreset(AppliancePreset preset) {
    final loaded = state;
    if (loaded is! BestHoursLoaded) return;
    emit(_rank(preset: preset, intervals: loaded.intervals));
  }

  /// The intervals still worth planning against: everything from now onward,
  /// today plus tomorrow when tomorrow has already been published.
  ///
  /// Two things matter here.
  ///
  /// Only future intervals are kept — recommending a 03:00 slot at 14:00 is
  /// not something the user can act on. The comparison is on absolute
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
    required AppliancePreset preset,
    required List<PowerbillEntity> intervals,
  }) {
    return BestHoursLoaded(
      preset: preset,
      intervals: intervals,
      windows: intervals.cheapestWindows(preset.duration),
      dearest: intervals.dearestWindow(preset.duration),
    );
  }
}
