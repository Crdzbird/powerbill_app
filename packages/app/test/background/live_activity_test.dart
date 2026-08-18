@TestOn('vm')
library;

import 'package:app/background/live_activity.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('ni.devotion.powerbill/live_activity');
  late List<MethodCall> calls;

  /// Stands in for the iOS half. [answer] is what it returns; a thrown
  /// [PlatformException] is what a refusal looks like.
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

  const window = LiveActivity();

  Future<bool> show() => window.show(
    title: 'Cheapest stretch',
    appliance: 'Washing machine',
    unit: '€/kWh',
    price: '0.08910',
    waiting: 'Cheap hours coming',
    running: 'Cheap hours now',
    startsAt: DateTime.utc(2026, 8, 18, 2),
    endsAt: DateTime.utc(2026, 8, 18, 4),
  );

  test('no native half means no countdown, not a crash', () async {
    // Every Android build and every test. `isSupported` false is what stops
    // the button being offered in the first place.
    expect(await window.isSupported, isFalse);
  });

  test('a refusal is an answer, not an error', () async {
    platform((_) => throw PlatformException(code: 'busy'));

    expect(await show(), isFalse);
  });

  test('the platform decides, not the caller', () async {
    // ActivityKit refuses when too many activities are already on screen
    // across every app, and the button has to reflect that rather than what
    // it asked for.
    platform((_) => false);

    expect(await show(), isFalse);
  });

  test('both instants travel, as UTC milliseconds', () async {
    platform((_) => true);

    expect(await show(), isTrue);
    final sent = calls.single.arguments as Map<Object?, Object?>;
    expect(calls.single.method, 'start');
    expect(
      sent['startsAt'],
      DateTime.utc(2026, 8, 18, 2).millisecondsSinceEpoch,
    );
    expect(sent['endsAt'], DateTime.utc(2026, 8, 18, 4).millisecondsSinceEpoch);
    // Both, because iOS renders the countdown itself from the pair and goes
    // on rendering it with this app dead.
    expect(sent['price'], '0.08910');
  });

  test('the words travel already translated', () async {
    platform((_) => true);

    await show();
    final sent = calls.single.arguments as Map<Object?, Object?>;
    expect(sent['waiting'], 'Cheap hours coming');
    expect(sent['running'], 'Cheap hours now');
    expect(sent['appliance'], 'Washing machine');
  });

  test('hiding asks the platform to end it', () async {
    platform((_) => true);

    await window.hide();

    expect(calls.single.method, 'end');
  });
}
