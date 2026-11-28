import 'package:app/background/price_alert_booking.dart';
import 'package:app/models/alerts/alert_kind.dart';
import 'package:app/models/extensions/price_alert_kind_extension.dart';

/// Which alert was tapped, and for which day.
///
/// Read from a push message's data, or from a local notification's payload,
/// so that all three ways in reach the same screen.
final class AlertTap {
  /// A tap on a [kind] alert, about [day] when it names one.
  const factory AlertTap(AlertKind kind, {String? day}) = AlertTap._;

  const AlertTap._(this.kind, {this.day});

  /// Which alert it was.
  final AlertKind kind;

  /// The `yyyy-MM-dd` day it was about, when it said.
  final String? day;

  /// Reads a push message's [data], or null when it is not an alert.
  static AlertTap? fromData(Map<String, dynamic>? data) {
    final kind = AlertKind.fromWire(data?['kind']);
    if (kind == null) return null;
    final day = data?['day'];
    return AlertTap(kind, day: day is String && day.isNotEmpty ? day : null);
  }

  /// Reads a local notification's [payload], or null when it is not an alert.
  ///
  /// Two shapes: the booking the threshold alert is scheduled with, and the
  /// [payload] this class writes for everything else.
  static AlertTap? fromPayload(String? payload) {
    if (payload == null || payload.isEmpty) return null;
    final booking = PriceAlertBooking.parse(payload);
    if (booking != null) return AlertTap(booking.kind.alertKind);
    return fromData(Uri.splitQueryString(payload));
  }

  /// What to attach to a local notification so a tap finds its way back.
  String get payload =>
      Uri(queryParameters: {'kind': kind.wire, 'day': ?day}).query;
}
