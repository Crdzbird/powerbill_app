import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import 'support/fake_device_keys.dart';
import 'support/scripted_adapter.dart';

void main() {
  late int renewals;
  late int clears;

  (PowerbillApiClient, ScriptedAdapter) client(Reply reply) {
    final adapter = ScriptedAdapter([reply]);
    final api = PowerbillApiClient(
      dio: Dio(BaseOptions(baseUrl: 'https://example.test'))
        ..httpClientAdapter = adapter,
      deviceKeys: FakeDeviceKeys(),
      policy: const RequestPolicy(backoff: Duration.zero),
    );
    api.attestStore.addClearListener(() => clears++);
    api.renewal.register = () async => renewals++;
    return (api, adapter);
  }

  setUp(() {
    renewals = 0;
    clears = 0;
  });

  test('a 401 with another code is left to the caller', () async {
    final (api, adapter) = client(rejected('admin_required'));

    await api.fetchSources();

    expect(adapter.uris, hasLength(1));
    expect(renewals, 0);
    expect(clears, 0);
  });

  test('a device code on an unguarded route is left alone', () async {
    final (api, adapter) = client(rejected('device_key_unknown'));

    await api.fetchTermsOfService();

    expect(adapter.uris, hasLength(1));
    expect(renewals, 0);
    expect(clears, 0);
  });
}
