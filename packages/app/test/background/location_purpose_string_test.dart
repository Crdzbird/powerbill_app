@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// That the app links no location component, and so needs no purpose string.
///
/// It never asks for a location and never reads one. It used to ship two
/// purpose strings anyway, because App Store validation reads the linked
/// binary rather than the code that runs, and OneSignal's umbrella subspec
/// pulls a location component in whether or not anything calls it. ITMS-90683
/// is the rejection that arrives when it is linked and unexplained.
///
/// `ONESIGNAL_DISABLE_LOCATION` drops it, and the Podfile sets it so that no
/// one has to remember to export it. Note that the same variable does nothing
/// in `Package.swift`: Xcode evaluates SwiftPM manifests in a sandbox that
/// scrubs the environment, which is the dead end recorded in tool/defines.sh.
/// This is the CocoaPods path, evaluated by `pod install` in an ordinary
/// shell.
///
/// Two things are asserted, because either one alone can be true while the
/// app is wrong. A `pod install` run against a Podfile that lost the flag
/// relinks the component while the plist still says nothing, which is the
/// rejection. Strings restored without the component is merely untidy, but it
/// is also the state this replaced and worth not drifting back into.
void main() {
  test('the location component is not linked', () {
    final lock = File('ios/Podfile.lock');
    expect(lock.existsSync(), isTrue, reason: 'run this from packages/app');

    expect(
      lock.readAsStringSync(),
      isNot(contains('OneSignalLocation')),
      reason:
          'the Podfile lost ONESIGNAL_DISABLE_LOCATION, or a pod install ran '
          'without it. Restore the flag rather than the purpose strings.',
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
