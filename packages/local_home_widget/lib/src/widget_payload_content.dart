import 'dart:convert';

import 'package:local_home_widget/src/widget_payload.dart';
import 'package:local_home_widget/src/widget_payload_codec.dart';

/// Comparing a payload with a stored one by what a reader would draw.
extension WidgetPayloadContent on WidgetPayload {
  /// Whether [stored] says the same as this payload, apart from `at`.
  ///
  /// `at` is the moment of publishing and differs on every publish, so a
  /// whole-string comparison would call every publish new. Anything else that
  /// differs, the day, tomorrow arriving, a translated word or the decimal
  /// separator, makes the two different. An absent or unreadable [stored] is
  /// never the same.
  bool sameContentAs(String? stored) {
    if (stored == null || stored.isEmpty) return false;
    try {
      final decoded = jsonDecode(stored);
      if (decoded is! Map<String, dynamic>) return false;
      return _withoutTime(decoded) == _withoutTime(toJson());
    } on Object {
      return false;
    }
  }
}

/// [json] encoded again without its publish time.
String _withoutTime(Map<String, dynamic> json) =>
    jsonEncode({...json}..remove('at'));
