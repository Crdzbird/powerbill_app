import 'dart:convert';

import 'package:device_key/device_key.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import 'support/recording_signer.dart';
import 'support/scripted_adapter.dart';

void main() {
  final frozen = DateTime.utc(2026, 12, 10, 12);
  late RecordingSigner signer;
  late ScriptedAdapter adapter;

  Dio dio({String base = 'https://example.test'}) =>
      Dio(BaseOptions(baseUrl: base))..httpClientAdapter = adapter;

  PowerbillApiClient client({String base = 'https://example.test'}) =>
      PowerbillApiClient(
        dio: dio(base: base),
        signer: signer,
        clock: () => frozen,
      );

  setUp(() {
    signer = RecordingSigner();
    adapter = ScriptedAdapter([ok]);
  });

  test('signs the path and query exactly as sent', () async {
    await client().fetchPowerbillsByLocalDate('2026-08-03');

    expect(signer.calls.single.method, 'GET');
    expect(signer.calls.single.uri, '/api/powerbills?date=2026-08-03');
    expect(adapter.headers.single[DeviceKeySigner.signatureHeader], isNotNull);
  });

  test('leaves the routes the server does not guard unsigned', () async {
    final api = client();
    await api.fetchTermsOfService(language: 'es');
    await api.attestChallenge();
    await api.refresh();

    expect(signer.calls, isEmpty);
    for (final sent in adapter.headers) {
      expect(sent.containsKey(DeviceKeySigner.signatureHeader), isFalse);
    }
  });

  test('two requests in one second get rising timestamps', () async {
    final api = client();
    await api.fetchSources();
    await api.fetchSources();

    expect(signer.calls[1].timestamp, greaterThan(signer.calls[0].timestamp));
  });

  test('a base URL with a path still signs the guarded routes', () async {
    await client(base: 'https://example.test/v1').fetchSources();

    expect(signer.calls.single.uri, '/v1/api/sources');
  });

  test('a signed POST signs the exact bytes it sends', () async {
    final signing = dio()
      ..interceptors.add(
        SigningInterceptor(
          signer: signer,
          keys: const NoDeviceKeys(),
          renewal: DeviceKeyRenewal(),
        ),
      );

    await signing.post<Object>('/api/sources', data: {'b': 2, 'a': 1});

    final sent = adapter.bodies.single! as String;
    expect(signer.bodies.single, utf8.encode(sent));
  });
}
