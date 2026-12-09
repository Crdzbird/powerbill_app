import 'dart:typed_data';

import 'package:device_key/device_key.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import 'support/fake_device_keys.dart';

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
  final now = DateTime.utc(2026, 12, 9);
  const ios = DeviceProof(platform: 'ios', keyId: 'k', assertion: 'a');
  const registered = AttestToken(
    token: 't',
    expiresIn: Duration(minutes: 15),
    deviceKeyId: 'id',
    deviceKeyExpiresIn: Duration(days: 30),
  );
  late List<Map<String, Object?>> verified;

  ApiEnvelope<T> wrap<T>(T data) =>
      ApiEnvelope<T>(data: data, meta: const ResponseMeta());

  setUp(() => verified = []);

  AttestService service({
    required DeviceKeys keys,
    DeviceAttestor? attestor,
    (ApiError?, ApiEnvelope<AttestChallenge>?)? challenge,
    AttestToken token = registered,
  }) => AttestService(
    keys: keys,
    clock: () => now,
    attestor: attestor ?? _FakeAttestor(ios),
    requestChallenge: () async =>
        challenge ?? (null, wrap(AttestChallenge(id: 'c1', challenge: bytes))),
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
          verified.add({
            'challenge': challengeId,
            'device_key': deviceKey,
            'chain': keyAttestation,
          });
          return (null, wrap(token));
        },
  );

  test('a registration commits the key the server accepted', () async {
    final keys = FakeDeviceKeys();

    await service(keys: keys).ensure();

    final current = await keys.current();
    expect(current?.publicKey, FakeDeviceKeys.spki);
    expect(current?.expiresAt, now.add(const Duration(days: 30)));
    expect(verified.single['device_key'], FakeDeviceKeys.spki);
    expect(verified.single['chain'], FakeDeviceKeys.chain);
  });

  test('the proof covers the challenge and the key together', () async {
    final attestor = _FakeAttestor(ios);

    await service(keys: FakeDeviceKeys(), attestor: attestor).ensure();

    expect(
      attestor.challenges.single,
      DeviceKeyBinding.bound(bytes, FakeDeviceKeys.spki),
    );
  });

  test('the key is made against the raw challenge', () async {
    final keys = FakeDeviceKeys();

    await service(keys: keys).ensure();

    expect(keys.created.single, bytes);
  });

  test('a server that registers no key leaves nothing committed', () async {
    final keys = FakeDeviceKeys();
    const plain = AttestToken(token: 't', expiresIn: Duration(minutes: 15));

    await service(keys: keys, token: plain).ensure();

    expect(await keys.current(), isNull);
  });

  test('no proof, no hardware or no challenge register nothing', () async {
    final unproved = FakeDeviceKeys();
    await service(keys: unproved, attestor: _FakeAttestor(null)).ensure();
    final hardwareless = FakeDeviceKeys(available: false);
    await service(keys: hardwareless).ensure();
    final unconfigured = FakeDeviceKeys();
    await service(
      keys: unconfigured,
      challenge: (const ApiError.malformed('not configured'), null),
    ).ensure();

    expect(await unproved.current(), isNull);
    expect(await hardwareless.current(), isNull);
    expect(await unconfigured.current(), isNull);
    expect(verified, isEmpty);
  });

  test('a key registered well into the future is left alone', () async {
    final keys = FakeDeviceKeys(
      current: DeviceKey(
        publicKey: FakeDeviceKeys.spki,
        expiresAt: now.add(const Duration(days: 8)),
      ),
    );

    await service(keys: keys).ensure();

    expect(verified, isEmpty);
  });

  test('a key close to its end is registered again', () async {
    final keys = FakeDeviceKeys(
      current: DeviceKey(
        publicKey: FakeDeviceKeys.spki,
        expiresAt: now.add(const Duration(days: 6)),
      ),
    );

    await service(keys: keys).ensure();

    expect(verified, hasLength(1));
  });

  test('renew registers even a key that looks fine', () async {
    final keys = FakeDeviceKeys(
      current: DeviceKey(
        publicKey: FakeDeviceKeys.spki,
        expiresAt: now.add(const Duration(days: 20)),
      ),
    );

    await service(keys: keys).renew();

    expect(verified, hasLength(1));
  });

  test('concurrent callers burn one challenge, not several', () async {
    final subject = service(keys: FakeDeviceKeys());

    await Future.wait([subject.ensure(), subject.ensure(), subject.renew()]);

    expect(verified, hasLength(1));
  });
}
