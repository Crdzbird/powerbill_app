@TestOn('vm')
library;

import 'package:app/background/watch_link.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('ni.devotion.powerbill/watch');
  late List<MethodCall> calls;

  void platform(Object? Function(MethodCall call) answer) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return answer(call);
        });
  }

  setUp(() => calls = []);

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  const link = WatchLink();

  test('no native half means nothing was sent, not a crash', () async {
    // Every Android build and every test.
    expect(await link.publish('{"day":"2026-08-18"}'), isFalse);
  });

  test('an empty payload is never sent', () async {
    platform((_) => true);

    expect(await link.publish(''), isFalse);
    expect(calls, isEmpty);
  });

  test('the payload travels verbatim', () async {
    platform((_) => true);

    expect(await link.publish('{"day":"2026-08-18"}'), isTrue);
    final sent = calls.single.arguments as Map<Object?, Object?>;
    expect(calls.single.method, 'publish');
    // The same string the widget stores. Re-encoding it here would be a
    // second place for the two to drift.
    expect(sent['payload'], '{"day":"2026-08-18"}');
  });

  test('no watch paired is an answer, not an error', () async {
    // What the phone reports when there is no watch, or the app is not on it.
    platform((_) => false);

    expect(await link.publish('{"day":"2026-08-18"}'), isFalse);
  });

  test('a refusal from the session is swallowed', () async {
    platform((_) => throw PlatformException(code: 'not_activated'));

    expect(await link.publish('{"day":"2026-08-18"}'), isFalse);
  });
}
