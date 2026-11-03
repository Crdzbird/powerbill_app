import 'dart:async';

import 'package:app/presentation/dashboard/cubit/powerbill/powerbill_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Tomorrow's intervals, once they are in the cache.
///
/// Read from the cache and never fetched. The evening prefetch is what lands
/// them, around 20:15 in Spain, and until then this holds an empty day, which
/// the tile reads as "not published yet" rather than as an error.
///
/// It follows the dashboard rather than owning a schedule. Every time today's
/// state changes, the hour turning included, it looks again, so a day that
/// was cached at 20:16 shows up by the next hour without a timer of its own.
final class TomorrowCubit extends Cubit<List<PowerbillEntity>> {
  /// Reads tomorrow through the repository.
  TomorrowCubit(this._repository) : super(const []);

  final PowerbillRepository _repository;

  /// Looks for the day after the one [state] shows, when that day is today.
  ///
  /// A day browsed from the calendar has no "tomorrow" worth offering: the
  /// day after last Tuesday is history, not a forecast.
  void follow(PowerbillState state) {
    if (state is! PowerbillLoaded || state.currentPowerbill == null) return;
    final day = state.localDate;
    if (day == null || day.isEmpty) return;
    unawaited(_load(day));
  }

  Future<void> _load(String day) async {
    final rows = await _repository.getPowerbillByDate(day.nextDay);
    if (isClosed) return;
    emit(rows);
  }
}
