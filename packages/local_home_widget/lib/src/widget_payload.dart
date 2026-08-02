import 'dart:convert';

import 'package:local_home_widget/src/widget_slot.dart';

/// A whole tariff day, published for the home-screen widgets to read.
///
/// Published in one write rather than the current hour pushed twenty-four
/// times: a widget must stay right long after the app is killed, and both
/// platforms can re-render from stored data without waking Dart — iOS builds
/// a timeline from it, Android reads it on each update.
class WidgetPayload {
  /// Creates a payload.
  const WidgetPayload({
    required this.tariffDay,
    required this.unit,
    required this.slots,
    required this.updatedAt,
    required this.bandLabels,
    required this.emptyLabel,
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
    bandLabels: {
      for (final entry in (json['labels'] as Map? ?? {}).entries)
        entry.key as String: entry.value as String,
    },
    emptyLabel: json['empty'] as String? ?? '',
  );

  /// Parses what was stored, or null if absent or unreadable. Unreadable
  /// must be survivable: this string outlives app versions, and a widget that
  /// threw on an old one would be blank with no way for the user to fix it.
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

  /// The publisher's calendar day.
  final String tariffDay;

  /// The unit shown next to the price.
  final String unit;

  /// Every interval of the day, in order.
  final List<WidgetSlot> slots;

  /// When this was published, in milliseconds since epoch.
  final int updatedAt;

  /// The band names, already translated. Carried here because neither widget
  /// can translate: a launcher and an extension each render in their own
  /// process, with no reach into the app's localisations.
  final Map<String, String> bandLabels;

  /// What to say when there is no price to show, already translated.
  final String emptyLabel;

  /// The slot covering [instant], or null when the day does not reach it.
  WidgetSlot? slotAt(int instant) {
    for (final slot in slots) {
      if (slot.covers(instant)) return slot;
    }
    return null;
  }

  /// Whether the published day no longer covers [instant].
  ///
  /// What "refresh at midnight" means here. Read from the data — the last
  /// slot's end — not the device clock, because the tariff day belongs to the
  /// publisher's zone. An empty day is always stale.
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
    'labels': bandLabels,
    'empty': emptyLabel,
  };
}
