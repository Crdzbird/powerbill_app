import 'package:powerbill_repository/powerbill_repository.dart';

/// Pulls tomorrow's prices in during the evening, so midnight is a cache read.
///
/// ## Why the evening at all
///
/// Spain's day-ahead prices are auctioned and published the afternoon before.
/// Until they are cached the app has nothing for tomorrow, so at 00:00 the
/// dashboard, the home-screen widget and every "cheapest hour" notification
/// are all looking at a day that has just ended — and stay that way until
/// somebody happens to open the app. That is the same problem the widget's
/// background refresh already exists to solve, one day earlier.
///
/// ## Why ten rather than the publication time
///
/// The auction result is usually out by half past eight, but "usually" is
/// doing real work in that sentence: the hour moves, and it moves furthest on
/// the days worth having data for. Ten leaves a wide margin, still lands
/// comfortably before midnight, and asks for the data once rather than
/// polling from eight.
///
/// ## What this is not
///
/// Not a scheduler. It answers "should this run now, and did it do anything",
/// and something with a clock has to ask it — see `EveningPrefetchGate`. That
/// split is deliberate: the decision is pure enough to test against a fixed
/// `now`, where anything holding a real timer is not.
final class EveningPrefetch {
  /// Reads and writes through the same repository the screens use, so a
  /// prefetched day is already in the cache they read from.
  const EveningPrefetch(this._repository);

  final PowerbillRepository _repository;

  /// The hour, local, from which tomorrow's prices are expected to exist.
  static const int fromHour = 22;

  /// Whether [now] falls inside the window.
  static bool isDue(DateTime now) => now.hour >= fromHour;

  /// How long from [now] until the window next opens.
  ///
  /// Zero when it is already open, so a caller can treat "run now" and "wait
  /// this long" as the same code path.
  static Duration untilWindow(DateTime now) {
    if (isDue(now)) return Duration.zero;
    return DateTime(now.year, now.month, now.day, fromHour).difference(now);
  }

  /// Fetches tomorrow when the window is open and it is not already cached.
  ///
  /// Returns whether a fetch actually went out, which is what makes this
  /// observable in a test without reaching for the network.
  ///
  /// Never throws. This runs unattended and its failure mode is simply that
  /// the app fetches on demand tomorrow, exactly as it did before any of this.
  Future<bool> run({DateTime? now}) async {
    try {
      if (!isDue(now ?? DateTime.now())) return false;

      // The publisher's day, not the device's — the same rule the rest of the
      // app follows, and the reason this is not `DateTime.now().day + 1`.
      // `nextDay` normalises through UTC, so month ends, leap days and the
      // Spanish clock changes all come out right.
      final today = await _repository.currentTariffDay(now: now);
      final tomorrow = today.nextDay;
      if (tomorrow == today) return false;

      // Asking twice a night for a day already stored is a request the server
      // pays for and the user's battery pays for.
      if (await _repository.recordsExist(tomorrow)) return false;

      final (error, _) = await _repository.fetchByDate(tomorrow);
      return error == null;
    } on Object {
      return false;
    }
  }
}
