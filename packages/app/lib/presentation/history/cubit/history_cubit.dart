import 'package:app/presentation/app/closed_guard.dart';
import 'package:app/presentation/history/cubit/month_summaries.dart';
import 'package:bloc/bloc.dart';
import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

part 'history_state.dart';

/// Browsable price history, a month at a time.
final class HistoryCubit extends Cubit<HistoryState>
    with ClosedGuard<HistoryState> {
  HistoryCubit(
    PowerbillRepository powerbillRepository, {
    this._summaries = const MonthSummaries(),
  }) : _powerbillRepository = powerbillRepository,
       super(const HistoryLoading());

  final PowerbillRepository _powerbillRepository;
  final MonthSummaries _summaries;

  /// Loads the month containing the current tariff day.
  @awaitNotRequired
  Future<void> load() async {
    final today = await _powerbillRepository.currentTariffDay();
    final date = today.asCalendarDate ?? DateTime.now();
    await loadMonth(year: date.year, month: date.month, today: today);
  }

  /// Loads one calendar month.
  Future<void> loadMonth({
    required int year,
    required int month,
    String? today,
  }) async {
    emit(const HistoryLoading());

    final tariffDay = today ?? await _powerbillRepository.currentTariffDay();
    // Day 0 of the next month is the last day of this one — no month-length
    // table, and leap years fall out for free.
    final lastDay = DateTime.utc(year, month + 1, 0).day;
    final from = DateTime.utc(year, month).asLocalDate;
    final to = DateTime.utc(year, month, lastDay).asLocalDate;

    final result = await _powerbillRepository.fetchRange(
      fromLocalDate: from,
      toLocalDate: to,
    );

    final error = result.$1;
    if (error != null) {
      emit(HistoryError(error, year: year, month: month));
      return;
    }

    final summaries = await _summaries.of(result.$2 ?? const []);
    emit(
      HistoryLoaded(
        year: year,
        month: month,
        today: tariffDay,
        summaries: summaries,
      ),
    );
  }

  /// Steps to the previous calendar month.
  Future<void> previousMonth() {
    final current = state;
    if (current is! HistoryLoaded) return Future.value();
    final previous = DateTime.utc(current.year, current.month - 1);
    return loadMonth(
      year: previous.year,
      month: previous.month,
      today: current.today,
    );
  }

  /// Steps to the next calendar month.
  Future<void> nextMonth() {
    final current = state;
    if (current is! HistoryLoaded) return Future.value();
    final next = DateTime.utc(current.year, current.month + 1);
    return loadMonth(
      year: next.year,
      month: next.month,
      today: current.today,
    );
  }
}
