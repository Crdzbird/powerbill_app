/// Field readers for the wire shape of a priced interval.
///
/// Separated from the model itself because they are about the *API's*
/// tolerances rather than about what a price is: which types a field has been
/// seen to arrive as, and what a missing one degrades to. Reading them next to
/// the field declarations made it hard to see either.
library;

/// Reads an absolute instant, defaulting to the epoch.
///
/// `starts_at`/`ends_at` carry a real UTC offset (`+02:00`), so parsing gives
/// the correct instant. `toUtc` only changes the representation, never the
/// moment — it makes "this is an instant, not a wall clock" explicit.
DateTime powerbillInstant(dynamic raw) {
  final parsed = DateTime.tryParse(raw as String? ?? '');
  if (parsed == null) {
    return DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
  }
  return parsed.toUtc();
}

/// Reads `amount` without ever going through a [double].
///
/// The API sends a JSON string; a number is tolerated only so a stray backend
/// regression degrades instead of crashing. Kept as the exact decimal string
/// that arrived — parsing here would lose the fifth decimal place.
String powerbillAmount(dynamic raw) {
  if (raw is String && raw.isNotEmpty) return raw;
  if (raw is num) return raw.toString();
  return '0';
}
