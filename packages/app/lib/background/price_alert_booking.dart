import 'package:local_powerbill/local_powerbill.dart';

/// One booked alert, in the form the OS will hand back.
///
/// `pending()` returns id, title, body and payload, but not the fire time,
/// which is the one thing reconciling needs. So the identity travels inside
/// the payload: the kind, the exact instant in UTC, and the tariff day the
/// plan was computed from.
///
///     cheapestHour|2026-08-12T12:00:00.000Z|2026-08-12
///
/// A bar-separated string rather than JSON because it is three fields written
/// and read in one place, and it stays legible in a log.
final class PriceAlertBooking {
  const PriceAlertBooking({
    required this.kind,
    required this.at,
    required this.localDate,
  });

  /// The booking [alert] would become.
  factory PriceAlertBooking.of(PriceAlert alert) => PriceAlertBooking(
    kind: alert.kind,
    at: alert.at,
    localDate: alert.window.localDate,
  );

  /// Reads back what [payload] describes, or null when it describes nothing.
  ///
  /// Null covers everything not written by this app: another feature's
  /// notification, and anything left by a build that wrote a different shape.
  /// An unreadable payload is treated as "not this plan", so it gets cancelled
  /// and rebooked rather than trusted.
  static PriceAlertBooking? parse(String? payload) {
    final parts = payload?.split('|');
    if (parts == null || parts.length != 3) return null;
    final kind = PriceAlertKind.values
        .where((value) => value.name == parts[0])
        .firstOrNull;
    final at = DateTime.tryParse(parts[1]);
    if (kind == null || at == null) return null;
    return PriceAlertBooking(kind: kind, at: at, localDate: parts[2]);
  }

  /// Which alert this is.
  final PriceAlertKind kind;

  /// The instant it fires, in UTC.
  final DateTime at;

  /// The tariff day the plan was computed from.
  final String localDate;

  /// What to write when booking.
  String get payload =>
      '${kind.name}|${at.toUtc().toIso8601String()}|$localDate';

  /// Whether [other] is this same booking, already made.
  ///
  /// Kind and instant only. The day is carried for the record, not for the
  /// comparison: two plans agreeing on what fires and when agree, and
  /// cancelling then rebooking an identical notification is churn that can
  /// only lose.
  bool matches(PriceAlertBooking other) =>
      kind == other.kind && at.isAtSameMomentAs(other.at);
}
