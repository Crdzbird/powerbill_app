@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The iOS widget bands prices with its own Swift port, because a WidgetKit
/// extension cannot run Dart.
///
/// Two implementations of the same rule is a liability: the same price banded
/// two ways would show one colour in the app and another on the home screen,
/// and nothing would fail — it would just look wrong to whoever noticed.
/// These tests read the Swift and hold it to the Dart.
void main() {
  late String swift;

  setUpAll(() {
    final file = File('ios/PowerbillWidget/DayBanding.swift');
    expect(
      file.existsSync(),
      isTrue,
      reason: 'run this from packages/app',
    );
    swift = file.readAsStringSync();
  });

  double swiftConstant(String name) {
    final match = RegExp(
      'static let $name = ([-0-9.]+)',
    ).firstMatch(swift);
    expect(match, isNotNull, reason: '$name has gone from DayBanding.swift');
    return double.parse(match!.group(1)!);
  }

  test('the band thresholds match Dart', () {
    expect(
      swiftConstant('averageBand'),
      PriceBand.averageBand,
      reason: 'a price would band differently in the widget than in the app',
    );
    expect(swiftConstant('peakBand'), PriceBand.peakBand);
  });

  test('the chart floor matches Dart', () {
    expect(swiftConstant('minimumBar'), DayRange.minimumBar);
  });

  test('the band names match the ones the views switch on', () {
    // The Swift views and the Kotlin provider both switch on these strings,
    // and an unrecognised one falls through to "average" rather than failing.
    for (final band in PriceBand.values) {
      expect(
        swift,
        contains('"${band.name}"'),
        reason: '${band.name} is not a band the Swift port can produce',
      );
    }
  });

  test('a flat day is the same height on both sides', () {
    expect(swift, contains('if range.isFlat { return 60 }'));
  });
}
