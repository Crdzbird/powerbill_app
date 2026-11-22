import 'dart:convert';

import 'package:powerbill_repository/powerbill_repository.dart';
import 'package:powerbill_ui/powerbill_ui.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// A day of prices, in the shape the watch stores them.
///
/// ## Why not the widget's payload
///
/// The watch reuses the widget's JSON today, and that payload is deliberately
/// lossy: its keys are one character and it carries no row id, series or
/// server-rendered label, because it is written into shared preferences and
/// read on every home-screen redraw. The watch keeps a database in the
/// phone's own schema, so it needs the columns that schema has.
///
/// ## Why the day and the series are hoisted
///
/// Both are constant for a payload, and a wholesale day is 96 rows. Repeating
/// them per row is a few kilobytes of the same two strings in a message with a
/// size limit.
class WatchPayload {
  /// Creates a payload for one day of one series.
  const WatchPayload({
    required this.localDate,
    required this.sourceCode,
    required this.rows,
  });

  /// The tariff day these rows belong to, `yyyy-MM-dd`.
  final String localDate;

  /// The series they came from, matching `price_sources.code`.
  final String sourceCode;

  /// The intervals, in the order the API sent them.
  final List<PowerbillEntity> rows;

  /// The wire version, so a watch on an older build can refuse a payload it
  /// would misread rather than store half of it.
  static const int version = 1;

  /// Encodes the payload, or an empty string when there is nothing to send.
  ///
  /// Bands are worked out here, against this day's own spread, exactly as the
  /// widget's builder does it. The watch is told the answer rather than the
  /// inputs for the same reason the widget is: banding means parsing exact
  /// decimal strings into doubles, and that is not a thing to ask a face
  /// rendering in its own process to do.
  String encode() {
    if (rows.isEmpty) return '';

    final values = [for (final row in rows) row.value.toDouble()];
    final min = values.reduce((a, b) => a < b ? a : b);
    final max = values.reduce((a, b) => a > b ? a : b);
    final average = values.reduce((a, b) => a + b) / values.length;

    return jsonEncode({
      'v': version,
      'day': localDate,
      'source': sourceCode,
      'rows': [
        for (final row in rows)
          {
            'i': row.id,
            // toUtc() changes the representation, never the instant, so the
            // number means what the watch assumes it means.
            's': row.startsAt.toUtc().millisecondsSinceEpoch,
            'e': row.endsAt.toUtc().millisecondsSinceEpoch,
            'a': row.value.toString(),
            'al': row.amountLabel,
            'h': row.rangeFor(ApiLanguage.tag ?? ''),
            'b': PriceBand.of(
              row.value.toDouble(),
              min: min,
              max: max,
              average: average,
            ).name,
          },
      ],
    });
  }
}
