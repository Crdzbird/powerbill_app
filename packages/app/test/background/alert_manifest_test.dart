@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  final manifest = File(
    'android/app/src/main/AndroidManifest.xml',
  ).readAsStringSync();

  test('a booked price alert has a receiver to show it', () {
    expect(
      manifest,
      contains(
        'android:name="com.dexterous.flutterlocalnotifications'
        '.ScheduledNotificationReceiver"',
      ),
      reason: 'without it Android fires the alarm and nothing is shown',
    );
  });

  test('exact timing can be granted', () {
    expect(
      manifest,
      contains('android.permission.SCHEDULE_EXACT_ALARM'),
    );
  });
}
