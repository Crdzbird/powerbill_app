@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// That the app links no location component, and so needs no purpose string.
///
/// It never asks for a location and never reads one. It used to ship two
/// purpose strings anyway, because App Store validation reads the linked
/// binary rather than the code that runs, and the push SDK it used then pulled
/// a location component in whether or not anything called it. ITMS-90683 is
/// the rejection that arrives when such a component is linked and unexplained.
///
/// That SDK is gone; alerts now come through Firebase Cloud Messaging, which
/// links nothing of the kind. These tests stay so that no dependency added
/// later brings one back quietly.
///
/// Two things are asserted, because either one alone can be true while the
/// app is wrong. A package that links a location component while the plist
/// still says nothing is the rejection. Strings restored without the
/// component is merely untidy, but it is also the state this replaced and
/// worth not drifting back into.
void main() {
  test('the location component is not linked', () {
    final lock = File(
      'ios/Runner.xcworkspace/xcshareddata/swiftpm/Package.resolved',
    );
    expect(lock.existsSync(), isTrue, reason: 'run this from packages/app');

    final packages = RegExp('"identity" : "([^"]+)"')
        .allMatches(lock.readAsStringSync())
        .map((match) => match.group(1)!.toLowerCase());

    expect(
      packages,
      everyElement(isNot(anyOf(contains('onesignal'), contains('location')))),
      reason:
          'a package brought a location component back. Drop it rather '
          'than adding the purpose strings.',
    );
  });

  test('no location purpose string is carried', () {
    final plist = File('ios/Runner/Info.plist');
    expect(plist.existsSync(), isTrue, reason: 'run this from packages/app');

    expect(
      plist.readAsStringSync(),
      isNot(contains('NSLocation')),
      reason: 'nothing in the app uses location, so nothing should explain it',
    );
  });
}
