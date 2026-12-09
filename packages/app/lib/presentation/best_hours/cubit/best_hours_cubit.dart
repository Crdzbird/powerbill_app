import 'package:app/background/evening_prefetch.dart';
import 'package:app/models/extensions/future_intervals_extension.dart';
import 'package:app/models/extensions/powerbill_cache_extension.dart';
import 'package:app/models/extensions/taxed_window.dart';
import 'package:app/presentation/app/closed_guard.dart';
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
final class BestHoursCubit extends Cubit<BestHoursState>
    with ClosedGuard<BestHoursState> {
  BestHoursCubit(PowerbillRepository powerbillRepository)
    : _powerbillRepository = powerbillRepository,
      super(const BestHoursLoading());

  final PowerbillRepository _powerbillRepository;

  /// Loads the day and ranks the windows for [appliance].
  ///
  /// The day is the publication zone's, not the device's. Tomorrow is
  /// prefetched first, once the evening has published it: `futureIntervals`
  /// appends it only if something already cached it, and an evening visit
  /// that found nothing met "not enough published hours left" over prices
  /// the server was holding. The prefetch is a no-op before the publication
  /// hour and once the day is stored, so asking costs a clock read.
  @awaitNotRequired
  Future<void> load({Appliance? appliance, DateTime? now}) async {
    final chosen = appliance ?? Appliance.initial;
    emit(const BestHoursLoading());

    final today = await _powerbillRepository.currentTariffDay(now: now);
    final stored = await _powerbillRepository.getPowerbillByDate(today);
    final cached = stored.coversMoment(now ?? DateTime.now());

    if (!cached) {
      final result = await _powerbillRepository.fetchByDate(today);
      final error = result.$1;
      if (error != null) {
        emit(BestHoursError(error));
        return;
      }
    }

    await EveningPrefetch(_powerbillRepository).run(now: now);

    final intervals = await _powerbillRepository.futureIntervals(
      today,
      now: now,
    );
    final whole = await _powerbillRepository.getPowerbillByDate(today);
    emit(_rank(appliance: chosen, intervals: intervals, wholeDay: whole));
  }

  /// Re-ranks for a different load. Pure computation, no I/O.
  void select(Appliance appliance) {
    final loaded = state;
    if (loaded is! BestHoursLoaded) return;
    emit(
      _rank(
        appliance: appliance,
        intervals: loaded.intervals,
        wholeDay: loaded.wholeDay,
      ),
    );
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
    List<PowerbillEntity> wholeDay = const [],
  }) => BestHoursLoaded(
    appliance: appliance,
    intervals: intervals,
    wholeDay: wholeDay,
    windows: intervals.cheapestWindows(appliance.duration),
    dearest: intervals.dearestWindow(appliance.duration),
  );
}
