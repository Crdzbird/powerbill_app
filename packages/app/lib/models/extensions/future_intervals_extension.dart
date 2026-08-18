import 'package:powerbill_repository/powerbill_repository.dart';

/// The intervals still worth planning against.
extension FutureIntervals on PowerbillRepository {
  /// Everything from [now] onward: today, plus tomorrow once published.
  ///
  /// Two things matter here, and both are why this is shared rather than
  /// written once per screen.
  ///
  /// Only future intervals are kept, since recommending a 03:00 slot at 14:00
  /// is not something anybody can act on. The comparison is on absolute
  /// instants, so it is right on any device timezone.
  ///
  /// Tomorrow is appended because Spanish prices are published a day ahead, so
  /// by the evening the useful answer is usually "03:00 tonight". The days are
  /// joined only where the data is genuinely contiguous, so a missing tomorrow
  /// shortens the search rather than inventing a window.
  Future<List<PowerbillEntity>> futureIntervals(
    String today, {
    DateTime? now,
  }) async {
    final instant = (now ?? DateTime.now()).toUtc();
    final rows = await getPowerbillByDate(today);
    // A calendar increment on the tariff day itself, so it stays anchored to
    // the publication zone rather than drifting onto the device's calendar.
    final next = await getPowerbillByDate(today.nextDay);

    return [
      ...rows,
      ...next,
    ].where((interval) => interval.endsAt.isAfter(instant)).toList();
  }
}
