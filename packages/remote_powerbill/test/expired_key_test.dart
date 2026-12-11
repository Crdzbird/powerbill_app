import 'package:device_key/device_key.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import 'support/fake_device_keys.dart';
import 'support/scripted_adapter.dart';

void main() {
  test('a key whose registration ended is renewed before use', () async {
    final now = DateTime.utc(2026, 12, 10, 12);
    var renewals = 0;
    final adapter = ScriptedAdapter([ok]);
    final keys = FakeDeviceKeys(
      current: DeviceKey(
        publicKey: FakeDeviceKeys.spki,
        expiresAt: now.subtract(const Duration(minutes: 1)),
      ),
    );
    final api = PowerbillApiClient(
      dio: Dio(BaseOptions(baseUrl: 'https://example.test'))
        ..httpClientAdapter = adapter,
      deviceKeys: keys,
      clock: () => now,
    );
    api.renewal.register = () async {
      renewals++;
      await keys.commit(now.add(const Duration(days: 30)));
    };

    await api.fetchSources();

    expect(renewals, 1);
    expect(adapter.headers.single[DeviceKeySigner.keyHeader], isNotNull);
  });
}
