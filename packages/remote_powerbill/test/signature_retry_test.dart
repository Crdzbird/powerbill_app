import 'dart:typed_data';

import 'package:device_key/device_key.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import 'support/fake_device_keys.dart';
import 'support/scripted_adapter.dart';

void main() {
  final now = DateTime.utc(2026, 12, 10, 12);
  final oldKey = DeviceKey(
    publicKey: Uint8List.fromList([9, 9, 9]),
    expiresAt: now.add(const Duration(days: 20)),
  );
  late FakeDeviceKeys keys;
  late int renewals;
  late int clears;

  (PowerbillApiClient, ScriptedAdapter) client(
    List<Reply> replies, {
    bool renewWorks = true,
  }) {
    final adapter = ScriptedAdapter(replies);
    final dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
      ..httpClientAdapter = adapter;
    final api = PowerbillApiClient(
      dio: dio,
      deviceKeys: keys,
      clock: () => now,
      policy: const RequestPolicy(backoff: Duration.zero),
    );
    api.attestStore.addClearListener(() => clears++);
    api.renewal.register = () async {
      renewals++;
      if (renewWorks) await keys.commit(now.add(const Duration(days: 30)));
    };
    return (api, adapter);
  }

  String? keyOf(Map<String, dynamic> headers) =>
      headers[DeviceKeySigner.keyHeader] as String?;

  setUp(() {
    keys = FakeDeviceKeys(current: oldKey);
    renewals = 0;
    clears = 0;
  });

  test('an expired key is renewed and the request sent again', () async {
    final (api, adapter) = client([rejected('device_key_expired'), ok]);

    final (error, sources) = await api.fetchSources();

    expect(error, isNull);
    expect(sources, isNotNull);
    expect(renewals, 1);
    expect(adapter.uris, hasLength(2));
    expect(keyOf(adapter.headers[0]), oldKey.id);
    expect(keyOf(adapter.headers[1]), DeviceKey.idOf(FakeDeviceKeys.spki));
    expect(clears, 0);
  });

  test('no retry when renewing yields no new key', () async {
    final (api, adapter) = client([
      rejected('device_key_unknown'),
    ], renewWorks: false);

    final (error, _) = await api.fetchSources();

    expect(error?.statusCode, 401);
    expect(adapter.uris, hasLength(1));
    expect(clears, 1, reason: 'recovery takes over in the background');
  });

  test('an invalid signature is retried once, signed afresh', () async {
    final (api, adapter) = client([rejected('device_signature_invalid'), ok]);

    final (error, _) = await api.fetchSources();

    expect(error, isNull);
    expect(renewals, 0);
    expect(
      adapter.headers[1][DeviceKeySigner.timestampHeader],
      isNot(adapter.headers[0][DeviceKeySigner.timestampHeader]),
    );
  });

  test('a request is retried once at most', () async {
    final (api, adapter) = client([rejected('device_signature_invalid')]);

    final (error, _) = await api.fetchSources();

    expect(error?.statusCode, 401);
    expect(adapter.uris, hasLength(2));
    expect(clears, 1);
  });
}
