import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// Records what it was asked to prove.
final class _FakeAttestor implements DeviceAttestor {
  _FakeAttestor(this._proof);

  final DeviceProof? _proof;
  final challenges = <Uint8List>[];

  @override
  Future<DeviceProof?> proof(Uint8List challenge) async {
    challenges.add(challenge);
    return _proof;
  }
}

void main() {
  final bytes = Uint8List.fromList([9, 8, 7]);

  ApiEnvelope<T> wrap<T>(T data) =>
      ApiEnvelope<T>(data: data, meta: const ResponseMeta());

  AttestService service({
    (ApiError?, ApiEnvelope<AttestChallenge>?)? challenge,
    (ApiError?, ApiEnvelope<AttestToken>?)? token,
    DeviceAttestor? attestor,
    List<String>? verifiedWith,
    AttestStore? store,
  }) => AttestService(
    store: store,
    attestor: attestor ?? _FakeAttestor(null),
    requestChallenge: () async =>
        challenge ??
        (
          null,
          wrap(
            AttestChallenge(id: 'c1', challenge: bytes),
          ),
        ),
    verify:
        ({
          required platform,
          required challengeId,
          keyId,
          assertion,
          integrityToken,
        }) async {
          verifiedWith?.add(challengeId);
          return token ??
              (
                null,
                wrap(
                  const AttestToken(
                    token: 't',
                    expiresIn: Duration(minutes: 10),
                  ),
                ),
              );
        },
  );

  test('a successful attestation yields a token to send', () async {
    final subject = service(
      attestor: _FakeAttestor(
        const DeviceProof(platform: 'ios', keyId: 'k', assertion: 'a'),
      ),
    );

    await subject.ensure();

    expect(subject.store.token, 't');
  });

  test('the proof is bound to the challenge bytes, not the id', () async {
    // The server's own note: the id is a lookup key, the value is the thing
    // being proved. Signing the id would prove nothing.
    final attestor = _FakeAttestor(
      const DeviceProof(platform: 'ios', keyId: 'k', assertion: 'a'),
    );

    await service(attestor: attestor).ensure();

    expect(attestor.challenges.single, bytes);
  });

  test(
    'an unconfigured server leaves the app unattested, not broken',
    () async {
      // 503 until attestation is switched on. Expected, not an error.
      final subject = service(
        challenge: (
          const ApiError.malformed('attestation is not configured'),
          null,
        ),
        attestor: _FakeAttestor(
          const DeviceProof(platform: 'ios', keyId: 'k', assertion: 'a'),
        ),
      );

      await subject.ensure();

      expect(subject.store.token, isNull);
    },
  );

  test('a device that cannot prove itself is not an error', () async {
    // Simulator, old OS, sideloaded build. Prices are public data.
    final subject = service(attestor: _FakeAttestor(null));

    await subject.ensure();

    expect(subject.store.token, isNull);
  });

  test('concurrent callers burn one challenge, not several', () async {
    // Each assertion is a real round trip to Apple, and a challenge is
    // one-shot.
    final verified = <String>[];
    final subject = service(
      verifiedWith: verified,
      attestor: _FakeAttestor(
        const DeviceProof(platform: 'ios', keyId: 'k', assertion: 'a'),
      ),
    );

    await Future.wait([subject.ensure(), subject.ensure(), subject.ensure()]);

    expect(verified, hasLength(1));
  });

  group('the store', () {
    test('stops offering a token before it expires', () {
      // A token that passes the check and expires mid-flight comes back as a
      // rejection, which is what attaching it was meant to avoid.
      var now = DateTime(2026, 8, 4, 12);
      final store = AttestStore(clock: () => now)
        ..save(const AttestToken(token: 't', expiresIn: Duration(seconds: 40)));

      expect(store.token, 't');
      now = now.add(const Duration(seconds: 20));
      expect(store.token, isNull, reason: 'inside the safety margin');
    });

    test('refuses a token that is already useless', () {
      final store = AttestStore()
        ..save(const AttestToken(token: '', expiresIn: Duration(minutes: 5)));

      expect(store.token, isNull);
    });
  });
}
