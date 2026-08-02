part of 'history_cubit.dart';

sealed class HistoryState extends Equatable {
  const HistoryState();

  @override
  List<Object?> get props => [];
}

final class HistoryLoading extends HistoryState {
  const HistoryLoading();
}

final class HistoryLoaded extends HistoryState {
  const HistoryLoaded({
    required this.year,
    required this.month,
    required this.today,
    this.summaries = const [],
  });

  /// The calendar year on screen.
  final int year;

  /// The calendar month on screen, 1-12.
  final int month;

  /// The current tariff day, so "today" can be marked without consulting the
  /// device clock.
  final String today;

  /// One entry per day that published anything, oldest first.
  final List<DailySummary> summaries;

  /// Summaries keyed by `yyyy-MM-dd`, for grid lookup.
  Map<String, DailySummary> get byDate => {
    for (final summary in summaries) summary.localDate: summary,
  };

  /// The days that actually have prices.
  Iterable<DailySummary> get withData => summaries.where((s) => s.hasData);

  /// The month's cheapest day by average price.
  DailySummary? get cheapestDay {
    final days = withData.toList();
    if (days.isEmpty) return null;
    return days.reduce((a, b) => a.average! <= b.average! ? a : b);
  }

  /// The month's dearest day by average price.
  DailySummary? get dearestDay {
    final days = withData.toList();
    if (days.isEmpty) return null;
    return days.reduce((a, b) => a.average! >= b.average! ? a : b);
  }

  /// The mean of the daily averages across the month, or null when the month
  /// published nothing.
  ///
  /// A mean of means, which is exact only while every day has the same number
  /// of intervals — so it is presented as a month overview, not as a bill.
  Decimal? get monthlyAverage {
    final days = withData.toList();
    if (days.isEmpty) return null;
    final total = days.fold<Decimal>(
      Decimal.zero,
      (sum, day) => sum + day.average!,
    );
    return (total / Decimal.fromInt(days.length)).toDecimal(
      scaleOnInfinitePrecision: 10,
    );
  }

  /// Whether anything at all is plotted this month.
  bool get hasData => withData.isNotEmpty;

  /// Where a day's average sits between the month's cheapest and dearest, on
  /// a 0..1 scale — 0 being the cheapest day.
  ///
  /// Works with negative prices because it interpolates between the real
  /// extremes rather than assuming a zero floor. Returns 0.5 for a flat month
  /// so nothing renders as artificially extreme.
  double intensityFor(DailySummary summary) {
    final low = cheapestDay?.average;
    final high = dearestDay?.average;
    final value = summary.average;
    if (low == null || high == null || value == null) return 0;
    if (low == high) return 0.5;
    final span = (high - low).toDouble();
    if (span == 0) return 0.5;
    return ((value - low).toDouble() / span).clamp(0.0, 1.0);
  }

  @override
  List<Object?> get props => [year, month, today, summaries];
}

final class HistoryError extends HistoryState {
  const HistoryError(this.error, {required this.year, required this.month});

  /// The failure. Branch on `error.code`, never on `error.message`.
  final ApiError error;

  /// The month that failed, so the UI can offer a retry for it.
  final int year;

  /// The month that failed, 1-12.
  final int month;

  /// Whether this was a bad request rather than a transient failure.
  bool get isUserError => error.isUserError;

  @override
  List<Object?> get props => [error, year, month];
}
