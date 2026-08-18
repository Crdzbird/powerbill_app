import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';
import 'package:remote_powerbill/src/models/powerbill_fields.dart';

/// {@template Powerbill}
/// One priced interval of the day, as served by `GET /api/powerbills`.
///
/// ```json
/// {
///   "id": 1,
///   "starts_at": "2026-08-02T00:00:00+02:00",
///   "ends_at":   "2026-08-02T01:00:00+02:00",
///   "amount": "0.20669",
///   "currency": "eur",
///   "cheapest": false,
///   "source": "ree_pvpc",
///   "local_date": "2026-08-02",
///   "local_start_time": "00:00",
///   "local_end_time": "01:00",
///   "hour_label": "00-01h"
/// }
/// ```
///
/// ## Never do timezone maths on these values
///
/// Dart's [DateTime] knows only UTC and the device's own zone — it has no
/// named-timezone support. A phone set to London calling `.toLocal()` on a
/// Madrid 12:00-13:00 tariff renders 11:00-12:00, which is simply wrong for
/// the user's electricity bill.
///
/// That is why every row ships pre-rendered display fields in the publication
/// zone (`meta.timezone`, currently `Europe/Madrid`):
///
/// - [startsAt] / [endsAt] are absolute instants. Use them for ordering, for
///   "is this the interval happening right now", and for comparisons.
/// - [localDate], [localStartTime], [localEndTime] and [hourLabel] are for
///   display. **Render them verbatim.** Do not derive them from [startsAt],
///   and do not add the `timezone` package to try.
/// {@endtemplate}
final class Powerbill extends Equatable {
  /// {@macro Powerbill}
  const Powerbill({
    required this.startsAt,
    required this.endsAt,
    this.id = 0,
    this.amount = '0',
    this.amountLabel = '',
    this.amountWithTax = '',
    this.amountWithTaxLabel = '',
    this.localDate = '',
    this.localStartTime = '',
    this.localEndTime = '',
    this.hourLabel = '',
    this.source = '',
    this.cheapest = false,
  });

  /// Builds a [Powerbill] from one decoded row of the `data` array.
  factory Powerbill.fromMap(Map<String, dynamic>? json) {
    if (json == null) return Powerbill.empty();
    return Powerbill(
      id: json['id'] as int? ?? 0,
      startsAt: powerbillInstant(json['starts_at']),
      endsAt: powerbillInstant(json['ends_at']),
      amount: powerbillAmount(json['amount']),
      // Rendered by the server for the language in X-Language, symbol and
      // unit included. Never parsed and never re-formatted — its separators
      // are whatever the language uses.
      amountLabel: json['amount_label'] as String? ?? '',
      // Empty on wholesale, where consumer tax does not apply and adding it
      // would produce a figure nobody is billed.
      amountWithTax: json['amount_with_tax'] as String? ?? '',
      amountWithTaxLabel: json['amount_with_tax_label'] as String? ?? '',
      localDate: json['local_date'] as String? ?? '',
      localStartTime: json['local_start_time'] as String? ?? '',
      localEndTime: json['local_end_time'] as String? ?? '',
      hourLabel: json['hour_label'] as String? ?? '',
      source: json['source'] as String? ?? '',
      cheapest: json['cheapest'] as bool? ?? false,
    );
  }

  /// Converts a [Map] or a JSON [String] into a [Powerbill].
  factory Powerbill.fromJson(dynamic data) {
    if (data == null) return Powerbill.empty();
    if (data is String) {
      final decoded = json.decode(data);
      if (decoded is Map) {
        return Powerbill.fromMap(Map<String, dynamic>.from(decoded));
      }
      return Powerbill.empty();
    }
    if (data is Map) return Powerbill.fromMap(Map<String, dynamic>.from(data));
    return Powerbill.empty();
  }

  /// A placeholder with no interval and a zero amount.
  ///
  /// Deliberately anchored at the epoch rather than `DateTime.now()`: a
  /// sentinel that silently claims to be "now" is how a missing row ends up
  /// rendered as if it were the current tariff.
  factory Powerbill.empty() => Powerbill(
    startsAt: DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    endsAt: DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
  );

  /// The interval id, unique per row across the whole backend.
  final int id;

  /// Absolute instant this interval begins. Held in UTC.
  ///
  /// For ordering and "is this now" only — never for display.
  final DateTime startsAt;

  /// Absolute instant this interval ends. Held in UTC.
  final DateTime endsAt;

  /// The price, as the exact decimal string the API sent, e.g. `"0.20669"`.
  ///
  /// **Kept as a [String] on purpose.** Prices run to five decimal places and
  /// small differences matter, so this must never round-trip through a
  /// [double]. Use [value] for arithmetic and comparisons.
  ///
  /// Prices can be negative — the wholesale series regularly goes below zero
  /// when Spanish solar output is high.
  final String amount;

  /// The same price rendered for the requested language, e.g. `0,23052 €/kWh`.
  ///
  /// Display only. Empty when the server had no value to render, and empty on
  /// anything cached before this field existed — a caller has to fall back
  /// rather than show a blank price.
  final String amountLabel;

  /// The same price with consumer tax added, exactly as the server computed
  /// it, or empty when the series carries none. Read rather than derived, so
  /// the rate lives on the server that knows it.
  final String amountWithTax;

  /// That figure rendered for the language in X-Language. Never parsed.
  final String amountWithTaxLabel;

  /// The tariff day as a plain date string, e.g. `"2026-08-02"`.
  ///
  /// A date, not a moment. The old API modelled this as an instant at UTC
  /// midnight, which made devices west of Madrid render the previous day.
  final String localDate;

  /// Wall-clock start in the publication zone, e.g. `"12:00"`. Print as-is.
  final String localStartTime;

  /// Wall-clock end in the publication zone, e.g. `"13:00"`. Print as-is.
  final String localEndTime;

  /// The label the Spanish sources publish, e.g. `"12-13h"`.
  ///
  /// **Not always an hour.** The wholesale series is published on 15-minute
  /// intervals, where this reads `"00:00-00:15"`. Do not parse it — display it.
  final String hourLabel;

  /// Which series this row came from, e.g. `ree_pvpc`.
  final String source;

  /// Whether this is the cheapest interval of its day.
  final bool cheapest;

  /// The price as an exact decimal, safe for arithmetic and comparison.
  ///
  /// Handles negatives correctly, unlike anything built on `max(0, …)`.
  Decimal get value => Decimal.tryParse(amount) ?? Decimal.zero;

  /// Whether this interval is below zero — a real, recurring case on the
  /// wholesale series, not a data error.
  bool get isNegative => value < Decimal.zero;

  /// Whether [instant] falls inside this interval: `startsAt <= t < endsAt`.
  ///
  /// Half-open on purpose, so back-to-back intervals never both match.
  /// Compares absolute instants, so it is correct regardless of the device's
  /// timezone and works for 15-minute rows as readily as hourly ones.
  bool covers(DateTime instant) {
    final utc = instant.toUtc();
    return !utc.isBefore(startsAt) && utc.isBefore(endsAt);
  }

  /// A display range built from the pre-rendered wall-clock fields.
  ///
  /// Prefers [hourLabel] — it is what the publisher itself prints. Falls back
  /// to `local_start_time`-`local_end_time` when the label is absent.
  String get displayRange {
    if (hourLabel.isNotEmpty) return hourLabel;
    if (localStartTime.isEmpty && localEndTime.isEmpty) return '';
    return '$localStartTime-$localEndTime';
  }

  /// Converts a JSON array — or a JSON [String] holding one — into a list.
  ///
  /// Note this takes the **`data` array**, not the whole envelope body. Use
  /// `ApiEnvelopeDecoder.decodeList` to unwrap `{data, meta}` first.
  static List<Powerbill> fromJsonList(dynamic data) {
    if (data == null) return <Powerbill>[];
    if (data is String) {
      final decoded = json.decode(data);
      if (decoded is List) return decoded.map(Powerbill.fromJson).toList();
      return <Powerbill>[];
    }
    if (data is List) return data.map(Powerbill.fromJson).toList();
    return <Powerbill>[];
  }

  /// Replicate this [Powerbill] with some changes.
  Powerbill copyWith({
    int? id,
    DateTime? startsAt,
    DateTime? endsAt,
    String? amount,
    String? amountLabel,
    String? amountWithTax,
    String? amountWithTaxLabel,
    String? localDate,
    String? localStartTime,
    String? localEndTime,
    String? hourLabel,
    String? source,
    bool? cheapest,
  }) {
    return Powerbill(
      id: id ?? this.id,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      amount: amount ?? this.amount,
      amountLabel: amountLabel ?? this.amountLabel,
      amountWithTax: amountWithTax ?? this.amountWithTax,
      amountWithTaxLabel: amountWithTaxLabel ?? this.amountWithTaxLabel,
      localDate: localDate ?? this.localDate,
      localStartTime: localStartTime ?? this.localStartTime,
      localEndTime: localEndTime ?? this.localEndTime,
      hourLabel: hourLabel ?? this.hourLabel,
      source: source ?? this.source,
      cheapest: cheapest ?? this.cheapest,
    );
  }

  /// Converts this [Powerbill] back to the API's wire shape.
  Map<String, dynamic> get toMap => {
    'id': id,
    'starts_at': startsAt.toIso8601String(),
    'ends_at': endsAt.toIso8601String(),
    'amount': amount,
    'amount_label': amountLabel,
    'amount_with_tax': amountWithTax,
    'amount_with_tax_label': amountWithTaxLabel,
    'local_date': localDate,
    'local_start_time': localStartTime,
    'local_end_time': localEndTime,
    'hour_label': hourLabel,
    'source': source,
    'cheapest': cheapest,
  };

  /// Returns a JSON [String] representation of this [Powerbill].
  String get toJson => json.encode(toMap);

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [
    id,
    startsAt,
    endsAt,
    amount,
    amountLabel,
    amountWithTax,
    amountWithTaxLabel,
    localDate,
    localStartTime,
    localEndTime,
    hourLabel,
    source,
    cheapest,
  ];
}
