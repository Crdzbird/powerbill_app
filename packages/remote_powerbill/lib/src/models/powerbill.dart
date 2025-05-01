import 'dart:convert';

import 'package:equatable/equatable.dart';

/// {@template Powerbill}
/// Model representing the Powerbill data.
/// {@endtemplate}
final class Powerbill extends Equatable {
  /// {@macro Powerbill}
  Powerbill({
    this.id = 0,
    DateTime? date,
    DateTime? start,
    DateTime? end,
    double? amount,
    double? ivaAmount,
    String? currency,
    this.cheapest = false,
  }) : date = date ?? DateTime.now(),
       start = start ?? DateTime.now(),
       end = end ?? DateTime.now(),
       amount = amount ?? 0.0,
       ivaAmount = ivaAmount ?? 0.0,
       currency = currency ?? '€/kWh';

  /// Factory constructor that accepts a [Map<String, dynamic>] as a parameter.
  /// Returns a [Powerbill] instance.
  factory Powerbill.fromMap(Map<String, dynamic>? json) {
    if (json == null) return Powerbill();
    return Powerbill(
      id: json['id'] as int? ?? 0,
      date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
      start:
          DateTime.tryParse(json['start'] as String? ?? '') ?? DateTime.now(),
      end: DateTime.tryParse(json['end'] as String? ?? '') ?? DateTime.now(),
      amount: double.tryParse(json['amount'] as String? ?? '') ?? 0.0,
      ivaAmount:
          (json['ivaAmount'] as double? ??
              double.tryParse(json['amount'] as String? ?? '') ??
              0.0) *
          1.21,
      currency: json['currency'] as String? ?? '€/kWh',
      cheapest: json['cheapest'] as bool? ?? false,
    );
  }

  /// Converts a [Map<String, dynamic>] or a [String] to a [Powerbill].
  factory Powerbill.fromJson(dynamic data) {
    if (data == null) return Powerbill();
    if (data is String) {
      return Powerbill.fromMap(json.decode(data) as Map<String, dynamic>);
    }
    if (data is Map<String, dynamic>) return Powerbill.fromMap(data);
    return Powerbill();
  }

  /// Converts a [List<dynamic>] to a list of [Powerbill].
  /// Returns an empty list if [data] is `null`.
  static List<Powerbill> fromJsonList(dynamic data) {
    if (data == null) return <Powerbill>[];
    if (data is String) {
      return List<Powerbill>.from(
        (json.decode(data) as Iterable<dynamic>).map(Powerbill.fromJson),
      );
    }
    if (data is List<dynamic>) {
      return List<Powerbill>.from(data.map(Powerbill.fromJson));
    }
    return <Powerbill>[];
  }

  /// Converts this [Powerbill] to a [String].
  /// Returns a [List<String>] representation of the [Powerbill].
  List<String> toJsonList() {
    return List<String>.from(
      List<dynamic>.from(toMap as Iterable).map((x) => json.encode(x)),
    );
  }

  /// The id of the power bill.
  final int id;

  /// The date of the power bill.
  final DateTime date;

  /// The start date of the power bill.
  final DateTime start;

  /// The end date of the power bill.
  final DateTime end;

  /// The amount of the power bill.
  final double amount;

  /// The amount of the power bill including VAT.
  final double ivaAmount;

  /// The currency of the power bill.
  final String currency;

  /// The cheapest power bill.
  final bool cheapest;

  /// Returns a [String] representation of the [Powerbill].
  String get toJson => json.encode(toMap);

  /// Replicate this [Powerbill] with some changes.
  Powerbill copyWith({
    int? id,
    DateTime? date,
    DateTime? start,
    DateTime? end,
    double? amount,
    double? ivaAmount,
    String? currency,
    bool? cheapest,
  }) {
    return Powerbill(
      id: id ?? this.id,
      date: date ?? this.date,
      start: start ?? this.start,
      end: end ?? this.end,
      amount: amount ?? this.amount,
      ivaAmount: ivaAmount ?? this.ivaAmount,
      currency: currency ?? this.currency,
      cheapest: cheapest ?? this.cheapest,
    );
  }

  /// Converts this [Powerbill] to a [Map<String, dynamic>].
  Map<String, dynamic> get toMap => {
    'id': id,
    'date': date.toIso8601String(),
    'start': start.toIso8601String(),
    'end': end.toIso8601String(),
    'amount': amount,
    'ivaAmount': ivaAmount,
    'currency': currency,
    'cheapest': cheapest,
  };

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [
    id,
    date,
    start,
    end,
    amount,
    ivaAmount,
    currency,
    cheapest,
  ];
}
