/// Calendar-date handling for the API's `local_date` strings.
///
/// `local_date` is a plain `"2026-08-02"` — a date, not a moment. These
/// helpers move between that string and a [DateTime] **without ever crossing a
/// timezone**: parsing yields local midnight, whose year/month/day are exactly
/// the ones parsed, and formatting reads those same three fields back out.
///
/// That round-trip is safe. Treating `local_date` as an *instant* is not, and
/// is precisely what made devices west of Madrid render the previous day under
/// the old API.
extension LocalDateString on String {
  /// Parses a `yyyy-MM-dd` string into a calendar [DateTime], or null.
  ///
  /// Only for widgets that require a [DateTime] — a date picker's bounds, for
  /// instance. Never use the result as an instant.
  DateTime? get asCalendarDate {
    final parts = split('-');
    if (parts.length != 3) return null;
    final year = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final day = int.tryParse(parts[2]);
    if (year == null || month == null || day == null) return null;
    return DateTime(year, month, day);
  }

  /// The calendar day after this one, or this string unchanged if it is not a
  /// date.
  ///
  /// Built by constructing `DateTime.utc(y, m, d + 1)` and letting Dart
  /// normalise the overflow, rather than adding a `Duration`. Adding 24 hours
  /// is wrong on a DST boundary, and UTC has no DST at all — so month and year
  /// rollovers, leap days and the Spanish clock changes all come out right.
  String get nextDay => plusDays(1);

  /// The day [days] before or after this one, by the same calendar
  /// arithmetic. Negative counts backwards.
  String plusDays(int days) {
    final date = asCalendarDate;
    if (date == null) return this;
    return DateTime.utc(date.year, date.month, date.day + days).asLocalDate;
  }
}

/// Renders a [DateTime] as the `yyyy-MM-dd` string the API expects.
extension CalendarDateTime on DateTime {
  /// The calendar day, formatted `yyyy-MM-dd`.
  ///
  /// Reads this [DateTime]'s own year/month/day fields — no conversion, so
  /// what the user picked in a date picker is what gets sent.
  ///
  /// Note this is the *device's* calendar day when called on
  /// `DateTime.now()`, which is not necessarily the publication zone's. Use
  /// `PowerbillRepository.currentTariffDay()` for "what day is it in Madrid".
  String get asLocalDate {
    final paddedMonth = month.toString().padLeft(2, '0');
    final paddedDay = day.toString().padLeft(2, '0');
    return '$year-$paddedMonth-$paddedDay';
  }
}
