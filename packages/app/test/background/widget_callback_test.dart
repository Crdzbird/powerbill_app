@TestOn('vm')
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_home_widget/local_home_widget.dart';

/// Registration runs from `main` before `runApp`, which makes it one of the
/// few places where a thrown exception costs the entire app rather than a
/// feature. iOS refuses to register until it knows the App Group and returns
/// a PlatformException saying so — awaited there, it meant the app launched to
/// a splash screen and stayed on it.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('home_widget');
  final calls = <String>[];

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    calls.clear();
  });

  void mock(Future<Object?>? Function(MethodCall) handler) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) {
          calls.add(call.method);
          return handler(call);
        });
  }

  test('names the App Group before asking to register', () async {
    mock((_) async => true);

    await registerWidgetCallback((_) {});

    expect(
      calls.indexOf('setAppGroupId'),
      lessThan(calls.indexOf('registerBackgroundCallback')),
      reason: 'iOS rejects registration until the container is known',
    );
  });

  test('a platform that refuses does not take the app down with it', () async {
    mock((call) async {
      if (call.method == 'registerBackgroundCallback') {
        throw PlatformException(code: '-4', message: 'not initialized');
      }
      return true;
    });

    await expectLater(registerWidgetCallback((_) {}), completes);
  });

  test('a missing plugin is survivable too', () async {
    // No handler at all, which is what a platform without the plugin looks
    // like from Dart.
    await expectLater(registerWidgetCallback((_) {}), completes);
  });
}
