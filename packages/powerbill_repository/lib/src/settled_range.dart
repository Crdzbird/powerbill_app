part of 'powerbill_repository.dart';

/// Whether the cache already holds everything the server could add for a span
/// of days, so browsing it needs no request at all.
///
/// ## Why this exists
///
/// History browses a month at a time and every step used to go to the network,
/// including steps into months the server cannot serve. The service keeps ten
/// days; the device keeps everything it has ever seen. So paging back to March
/// fetched the same ten days of today's prices, threw them away for being
/// outside the range, and rendered March from the cache anyway, having made
/// the user wait and watch a spinner for the privilege.
///
/// ## The rule
///
/// A published price never changes. That is what makes this safe rather than
/// merely fast, and it is the whole of the reasoning:
///
///   * a span that ended before today is **closed**. Nothing can be added to
///     it and nothing in it can move, so the cache is the whole truth;
///   * every other span has to be asked for. A span containing today can still
///     grow, and one starting after tomorrow depends on an evening
///     publication the cache cannot know about.
///
/// An empty cache is never settled, whatever the dates say. A closed month
/// nobody has ever loaded has to be asked for once, even if the answer is
/// likely to be nothing.
///
/// ## What this used to get wrong
///
/// A span containing today was treated as settled whenever today itself was
/// cached, on the reasoning that everything earlier was closed by the first
/// rule. But closed means *immutable*, not *present*: a day nobody ever
/// fetched is closed and absent at the same time. On a fresh install the
/// dashboard caches today at launch, so the very first History open declared
/// the whole month settled and rendered it from a cache holding one day, with
/// the month average, the cheapest day and the priciest day all being that
/// day. The server was never asked. Older installs hid it, because by then
/// they had banked the month for other reasons.
///
/// Dates are `yyyy-MM-dd`, which sorts lexicographically, so these are string
/// comparisons rather than parsed ones.
bool isSettledRange({
  required String toLocalDate,
  required String currentTariffDay,
  required List<PowerbillEntity> cached,
}) {
  if (cached.isEmpty) return false;
  return toLocalDate.compareTo(currentTariffDay) < 0;
}

extension on PowerbillUsecase {
  /// The cached rows for a span, when they are all there is to have.
  ///
  /// Null means "ask the server". The tariff day is resolved only when the
  /// dates are close enough for it to matter, because resolving it can itself
  /// reach the network: a device whose cache holds March and nothing else has
  /// no interval covering now, and `currentTariffDay` then asks the API which
  /// day it is. Paying a request to find out that March is old would defeat
  /// the point of the whole file.
  Future<List<PowerbillEntity>?> _settledRows(String from, String to) async {
    // Filtered by the selected series, as both of `fetchRange`'s other reads
    // are. Unfiltered, a cache holding the wholesale day could settle a span
    // the user is browsing in PVPC, and the rows handed back would be a mix of
    // the two.
    final cached = await _powerbillDao.getPowerbillsByDateRange(
      from,
      to,
      sourceCode: _code,
    );
    if (cached.isEmpty) return null;

    // Two days of slack around the device's own date, which is enough for any
    // timezone offset and for a tariff day that runs to a different boundary
    // than the calendar one. Anything older than that is closed on any clock.
    final settledBefore = DateTime.now().toUtc().subtract(
      const Duration(days: 2),
    );
    if (to.compareTo(settledBefore.asLocalDate) < 0) return cached;

    return isSettledRange(
          toLocalDate: to,
          currentTariffDay: await currentTariffDay(),
          cached: cached,
        )
        ? cached
        : null;
  }
}
