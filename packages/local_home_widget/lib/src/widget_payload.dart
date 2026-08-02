import 'dart:convert';

import 'package:local_home_widget/src/widget_slot.dart';

/// A whole tariff day, published for the home-screen widgets to read.
///
/// The day is published in one write rather than the current hour being
/// pushed twenty-four times. A widget has to keep showing the right price
/// long after the app has been killed, and both platforms can re-render from
/// stored data without waking Dart at all — iOS builds a timeline from it,
/// Android reads it on each update. Pushing only "now" would mean the app
/// must run every hour, which neither platform will promise.
class WidgetPayload {
  /// Creates a payload.
  const WidgetPayload({
    required this.tariffDay,
    required this.unit,
    required this.slots,
    required this.updatedAt,
  });

  /// Reads a payload back from stored JSON.
  factory WidgetPayload.fromJson(Map<String, dynamic> json) => WidgetPayload(
    tariffDay: json['day'] as String,
    unit: json['unit'] as String,
    slots: [
      for (final slot in json['slots'] as List<dynamic>)
        WidgetSlot.fromJson(slot as Map<String, dynamic>),
    ],
    updatedAt: json['at'] as int,
  );

  /// Parses what was stored, or null if it is absent or unreadable.
  ///
  /// Unreadable has to be survivable: this string outlives app versions, and
  /// a widget that threw on an old payload would be a permanently blank
  /// widget with no way for the user to clear it.
  static WidgetPayload? tryParse(String? stored) {
    if (stored == null || stored.isEmpty) return null;
    try {
      final decoded = jsonDecode(stored);
      if (decoded is! Map<String, dynamic>) return null;
      return WidgetPayload.fromJson(decoded);
    } on Object {
      return null;
    }
  }

  /// The publisher's calendar day, `yyyy-MM-dd`.
  final String tariffDay;

  /// The unit shown next to the price.
  final String unit;

  /// Every interval of the day, in order.
  final List<WidgetSlot> slots;

  /// When this was published, in milliseconds since epoch.
  final int updatedAt;

  /// The slot covering [instant], or null when the day does not reach it.
  WidgetSlot? slotAt(int instant) {
    for (final slot in slots) {
      if (slot.covers(instant)) return slot;
    }
    return null;
  }

  /// Whether the published day no longer covers [instant].
  ///
  /// This is what "refresh at midnight" actually means here. The rollover is
  /// read from the data — the last slot's end — rather than from the device
  /// clock striking twelve, because the tariff day belongs to the publisher's
  /// zone and a phone in another one would otherwise roll over at the wrong
  /// moment. An empty day is always stale.
  bool isStaleAt(int instant) =>
      slots.isEmpty || instant >= slots.last.endsAt;

  /// The string that gets stored where both platforms can read it.
  String encode() => jsonEncode(toJson());

  /// This payload as JSON.
  Map<String, dynamic> toJson() => {
    'day': tariffDay,
    'unit': unit,
    'slots': [for (final slot in slots) slot.toJson()],
    'at': updatedAt,
  };
}
