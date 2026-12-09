import 'package:local_isolate/local_isolate.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// Rolls a month of intervals into one summary per day, off the UI thread
/// once the month is big enough to be worth the hop.
///
/// Measured at 2 to 8 ms a month on the UI thread, which is a dropped frame
/// at the top of that range. The hop is not free either: the rows are copied
/// over and the summaries copied back, about the 2.6 ms `ComputeIsolateRunner`
/// measured for its own payloads. So an hourly month, 744 rows at most, stays
/// where it is, and a quarter-hourly month, close to 3000, moves.
final class MonthSummaries {
  /// Summarises through [runner] above [offThreadAbove] rows.
  const factory MonthSummaries({
    IsolateRunner runner,
    int offThreadAbove,
  }) = MonthSummaries._;

  const MonthSummaries._({
    this.runner = const ComputeIsolateRunner(),
    this.offThreadAbove = defaultOffThreadAbove,
  });

  /// Above an hourly month and below a quarter-hourly one.
  static const int defaultOffThreadAbove = 1000;

  /// Where a big month is summarised.
  final IsolateRunner runner;

  /// The most rows summarised on the calling thread.
  final int offThreadAbove;

  /// One summary per day of [rows], oldest first, wherever it was worked out.
  Future<List<DailySummary>> of(List<PowerbillEntity> rows) async {
    if (rows.length <= offThreadAbove) return rows.dailySummaries();
    return await _offThread(runner, rows);
  }

  /// Static, so the closure carries the rows across and nothing else.
  static Future<List<DailySummary>> _offThread(
    IsolateRunner runner,
    List<PowerbillEntity> rows,
  ) => runner.runHeavy(rows.dailySummaries);
}
