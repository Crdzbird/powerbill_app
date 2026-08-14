@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The purpose strings that answer ITMS-90683.
///
/// The app never asks for a location and never reads one. OneSignal's SDK
/// links a location component, and App Store validation reads the linked
/// binary rather than the code that runs: an app that references the API needs
/// a purpose string whether or not it calls it, and the upload is rejected
/// without one.
///
/// `ONESIGNAL_DISABLE_LOCATION` is the other way out and does not work here —
/// `tool/defines.sh` records why. So these two keys are the answer, and this
/// test is here because the rejection arrives days later, from a machine, long
/// after whoever removed the key has moved on.
void main() {
  late String plist;

  setUpAll(() {
    final file = File('ios/Runner/Info.plist');
    expect(file.existsSync(), isTrue, reason: 'run this from packages/app');
    plist = file.readAsStringSync();
  });

  /// Both keys, not one. The submission that was rejected carried
  /// `WhenInUse` alone, and validation asked for `AlwaysAndWhenInUse` by name.
  for (final key in const [
    'NSLocationWhenInUseUsageDescription',
    'NSLocationAlwaysAndWhenInUseUsageDescription',
  ]) {
    test('$key carries a purpose string', () {
      final match = RegExp(
        '<key>$key</key>\\s*<string>([^<]*)</string>',
      ).firstMatch(plist);

      expect(match, isNotNull, reason: '$key has gone from Info.plist');
      // An empty string is a key Apple still rejects, and a short one reads as
      // a placeholder to whoever reviews it.
      expect(
        match!.group(1)!.trim().length,
        greaterThan(40),
        reason: '$key needs a sentence saying why, not a word',
      );
    });
  }
}
