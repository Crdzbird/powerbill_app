import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_home_widget/local_home_widget.dart';

WidgetPayload build({String? decimalSeparator}) {
  final start = DateTime.utc(2026, 8, 1, 22);
  final intervals = <IntervalInput>[
    (
      startsAt: start,
      endsAt: start.add(const Duration(hours: 1)),
      label: '0-1h',
      amount: '0.275',
      value: Decimal.parse('0.275'),
    ),
  ];
  if (decimalSeparator == null) {
    return WidgetPayloadBuilder.build(
      day: '2026-08-02',
      unit: 'EUR/kWh',
      intervals: intervals,
      updatedAt: start,
    );
  }
  return WidgetPayloadBuilder.build(
    day: '2026-08-02',
    unit: 'EUR/kWh',
    intervals: intervals,
    updatedAt: start,
    decimalSeparator: decimalSeparator,
  );
}

void main() {
  group('the decimal separator', () {
    test('travels with the payload and survives storage', () {
      final restored = parseWidgetPayload(
        build(decimalSeparator: ',').encode(),
      );

      expect(restored!.decimalSeparator, ',');
    });

    test('leaves the amount parseable for the native readers', () {
      final json = jsonDecode(build(decimalSeparator: ',').encode()) as Map;
      final slot = (json['slots'] as List).single as Map;

      expect(json['dec'], ',');
      expect(slot['a'], '0.275');
    });

    test('defaults to the point when the language was not given', () {
      expect(build().decimalSeparator, '.');
    });

    test('reads as the point from a payload written before it existed', () {
      final json = jsonDecode(build().encode()) as Map<String, dynamic>
        ..remove('dec');

      expect(parseWidgetPayload(jsonEncode(json))!.decimalSeparator, '.');
    });
  });
}
