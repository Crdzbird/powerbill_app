import 'dart:convert';

import 'package:local_home_widget/src/widget_payload.dart';
import 'package:local_home_widget/src/widget_slot.dart';

/// Getting a payload in and out of the one string both platforms read.
///
/// Separate from the model because the shape on disk outlives the shape in
/// memory: this string is written by one app version and read by the next,
/// and by two native decoders that know nothing about Dart.
extension WidgetPayloadCodec on WidgetPayload {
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
    'cheapest': cheapestLabel,
    'tomorrow': [for (final slot in tomorrow) slot.toJson()],
    'tomorrow_day': tomorrowDay,
    'api': baseUrl,
    'dec': decimalSeparator,
  };
}

/// Reads back what was stored, or null if it is absent or unreadable.
///
/// Unreadable must be survivable: a widget that threw on a payload written by
/// an older version would be blank with no way for the user to clear it.
WidgetPayload? parseWidgetPayload(String? stored) {
  if (stored == null || stored.isEmpty) return null;
  try {
    final decoded = jsonDecode(stored);
    if (decoded is! Map<String, dynamic>) return null;
    return WidgetPayload(
      tariffDay: decoded['day'] as String,
      unit: decoded['unit'] as String,
      updatedAt: decoded['at'] as int,
      emptyLabel: decoded['empty'] as String? ?? '',
      cheapestLabel: decoded['cheapest'] as String? ?? '',
      tomorrowDay: decoded['tomorrow_day'] as String? ?? '',
      tomorrow: [
        for (final slot in (decoded['tomorrow'] as List<dynamic>? ?? []))
          WidgetSlot.fromJson(slot as Map<String, dynamic>),
      ],
      baseUrl: decoded['api'] as String? ?? '',
      decimalSeparator: decoded['dec'] as String? ?? '.',
      bandLabels: {
        for (final entry in (decoded['labels'] as Map? ?? {}).entries)
          entry.key as String: entry.value as String,
      },
      slots: [
        for (final slot in decoded['slots'] as List<dynamic>)
          WidgetSlot.fromJson(slot as Map<String, dynamic>),
      ],
    );
  } on Object {
    return null;
  }
}
