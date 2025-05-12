import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:floor/floor.dart';

/// {@template PowerbillEntity}
/// Model representing the PowerbillEntity data.
/// {@endtemplate}
@entity
class PowerbillEntity extends Equatable {
  /// {@macro PowerbillEntity}
  PowerbillEntity({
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

  /// Default constructor for [PowerbillEntity].
  PowerbillEntity.defaultConstructor()
    : id = 0,
      date = DateTime.now(),
      start = DateTime.now(),
      end = DateTime.now(),
      amount = 0.0,
      ivaAmount = 0.0,
      currency = '€/kWh',
      cheapest = false;

  /// Factory constructor that accepts a [Map<String, dynamic>] as a parameter.
  /// Returns a [PowerbillEntity] instance.
  factory PowerbillEntity.fromMap(Map<String, dynamic>? json) {
    if (json == null) return PowerbillEntity();
    return PowerbillEntity(
      id: json['id'] as int? ?? 0,
      date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
      start:
          DateTime.tryParse(json['start'] as String? ?? '') ?? DateTime.now(),
      end: DateTime.tryParse(json['end'] as String? ?? '') ?? DateTime.now(),
      amount: json['amount'] as double? ?? 0.0,
      ivaAmount: (json['ivaAmount'] as double? ?? 0.0) * 1.21,
      currency: json['currency'] as String? ?? '€/kWh',
      cheapest: json['cheapest'] as bool? ?? false,
    );
  }

  /// Converts a [Map<String, dynamic>] or a [String] to a [PowerbillEntity].
  factory PowerbillEntity.fromJson(dynamic data) {
    if (data == null) return PowerbillEntity();
    if (data is String) {
      return PowerbillEntity.fromMap(json.decode(data) as Map<String, dynamic>);
    }
    if (data is Map<String, dynamic>) return PowerbillEntity.fromMap(data);
    return PowerbillEntity();
  }

  /// Converts a [List<dynamic>] to a list of [PowerbillEntity].
  /// Returns an empty list if [data] is `null`.
  static List<PowerbillEntity> fromJsonList(dynamic data) {
    if (data == null) return <PowerbillEntity>[];
    if (data is String) {
      return List<PowerbillEntity>.from(
        (json.decode(data) as Iterable<dynamic>).map(PowerbillEntity.fromJson),
      );
    }
    if (data is List<dynamic>) {
      return List<PowerbillEntity>.from(data.map(PowerbillEntity.fromJson));
    }
    return <PowerbillEntity>[];
  }

  /// Converts this [PowerbillEntity] to a [String].
  /// Returns a [List<String>] representation of the [PowerbillEntity].
  List<String> toJsonList() {
    return List<String>.from(
      List<dynamic>.from(toMap as Iterable).map((x) => json.encode(x)),
    );
  }

  @primaryKey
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

  /// Returns a [String] representation of the [PowerbillEntity].
  String get toJson => json.encode(toMap);

  /// Replicate this [PowerbillEntity] with some changes.
  PowerbillEntity copyWith({
    int? id,
    DateTime? date,
    DateTime? start,
    DateTime? end,
    double? amount,
    double? ivaAmount,
    String? currency,
    bool? cheapest,
  }) {
    return PowerbillEntity(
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

  /// Converts this [PowerbillEntity] to a [Map<String, dynamic>].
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
