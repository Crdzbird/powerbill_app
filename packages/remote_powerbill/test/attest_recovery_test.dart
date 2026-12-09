import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import 'support/fake_device_keys.dart';

final class _Attestor implements DeviceAttestor {
  const _Attestor();

  @override
  Future<DeviceProof?> proof(Uint8List challenge) async =>
      const DeviceProof(platform: 'ios', keyId: 'k', assertion: 'a');
}

/// An attest service whose server answers with a token only when [grants].
final class _Server {
  int challenges = 0;
  bool grants = false;

  late final AttestService service = AttestService(
    attestor: const _Attestor(),
    keys: FakeDeviceKeys(),
    requestChallenge: () async {
      challenges++;
      return (
        null,
        ApiEnvelope(
          data: AttestChallenge(id: 'c', challenge: Uint8List.fromList([1])),
          meta: const ResponseMeta(),
        ),
      );
    },
    verify:
        ({
          required platform,
          required challengeId,
          keyId,
          assertion,
          integrityToken,
          deviceKey,
          keyAttestation,
        }) async {
          if (!grants) return (const ApiError.malformed('refused'), null);
          return (
            null,
            const ApiEnvelope(
              data: AttestToken(
                token: 't',
                expiresIn: Duration(minutes: 10),
                deviceKeyId: 'id',
                deviceKeyExpiresIn: Duration(days: 30),
              ),
              meta: ResponseMeta(),
            ),
          );
        },
  );
}

void main() {
  late _Server server;
  late List<Duration> waited;

  setUp(() {
    server = _Server();
    waited = [];
    AttestRecovery(
      service: server.service,
      backoff: const [Duration(seconds: 1), Duration(seconds: 2)],
      wait: (pause) async => waited.add(pause),
    ).listen();
  });

  Future<void> settle() => pumpEventQueue();

  test('a cleared token is asked for again after a pause', () async {
    server.grants = true;

    server.service.store.clear();
    await settle();

    expect(waited, [const Duration(seconds: 1)]);
    expect(server.challenges, 1);
    expect(server.service.store.token, 't');
  });

  test('a refusal backs off through the schedule, then gives up', () async {
    server.service.store.clear();
    await settle();

    expect(waited, [const Duration(seconds: 1), const Duration(seconds: 2)]);
    expect(server.challenges, 2);
    expect(server.service.store.token, isNull);
  });

  test('a burst of rejections starts one recovery', () async {
    server.grants = true;

    server.service.store
      ..clear()
      ..clear()
      ..clear();
    await settle();

    expect(server.challenges, 1);
  });

  test('a 401 through the interceptor starts it', () async {
    server.grants = true;
    final dio = Dio()
      ..interceptors.add(DioInterceptor(store: server.service.store))
      ..httpClientAdapter = _Unauthorised();

    await expectLater(
      dio.get<void>('https://example.test/api/powerbills'),
      throwsA(isA<DioException>()),
    );
    await settle();

    expect(server.service.store.token, 't');
  });
}

final class _Unauthorised implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString('', 401);

  @override
  void close({bool force = false}) {}
}
