import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

void main() {
  late DateTime now;
  late int runs;
  late DeviceKeyRenewal renewal;

  setUp(() {
    now = DateTime.utc(2026, 12, 10, 12);
    runs = 0;
    renewal = DeviceKeyRenewal(clock: () => now);
  });

  test('does nothing until something can register', () async {
    await renewal.renew();

    expect(runs, 0);
  });

  test('callers during a run share it', () async {
    final gate = Completer<void>();
    renewal.register = () async {
      runs++;
      await gate.future;
    };

    final first = renewal.renew();
    final second = renewal.renew();
    gate.complete();
    await Future.wait([first, second]);

    expect(runs, 1);
  });

  test('waits out the cooldown before registering again', () async {
    renewal.register = () async => runs++;

    await renewal.renew();
    now = now.add(const Duration(seconds: 30));
    await renewal.renew();
    expect(runs, 1);

    now = now.add(DeviceKeyRenewal.defaultCooldown);
    await renewal.renew();
    expect(runs, 2);
  });
}
