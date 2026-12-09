import 'package:device_key/device_key.dart';
import 'package:remote_powerbill/src/client/attest/attest_store.dart';
import 'package:remote_powerbill/src/client/attest/attest_verify.dart';
import 'package:remote_powerbill/src/client/attest/device_attestor.dart';
import 'package:remote_powerbill/src/client/attest/device_key_binding.dart';
import 'package:remote_powerbill/src/models/api_envelope.dart';
import 'package:remote_powerbill/src/models/api_error.dart';
import 'package:remote_powerbill/src/models/attest_challenge.dart';

/// Registers this install's device key: a challenge, a platform proof bound
/// to the key, the server's verify, and a commit of the key it accepted.
///
/// Never throws and never blocks a request. A device that cannot register,
/// an emulator, an old OS, no Play services, no network, carries on unsigned.
final class AttestService {
  /// Creates the service.
  factory AttestService({
    required Future<(ApiError?, ApiEnvelope<AttestChallenge>?)> Function()
    requestChallenge,
    required AttestVerify verify,
    required DeviceAttestor attestor,
    required DeviceKeys keys,
    AttestStore? store,
    DateTime Function()? clock,
  }) = AttestService._;

  AttestService._({
    required this._requestChallenge,
    required this._verify,
    required this._attestor,
    required this._keys,
    AttestStore? store,
    DateTime Function()? clock,
  }) : store = store ?? AttestStore(),
       _clock = clock ?? DateTime.now;

  /// How long before its registration ends a key is registered again.
  static const renewBefore = Duration(days: 7);

  final Future<(ApiError?, ApiEnvelope<AttestChallenge>?)> Function()
  _requestChallenge;
  final AttestVerify _verify;
  final DeviceAttestor _attestor;
  final DeviceKeys _keys;
  final DateTime Function() _clock;

  /// Where the token from the last registration lives.
  final AttestStore store;

  Future<void>? _inFlight;

  /// Registers unless the current key stays registered beyond [renewBefore].
  /// Concurrent callers share one run.
  Future<void> ensure() => _once(() async {
    final expiry = (await _keys.current())?.expiresAt;
    if (expiry != null && expiry.isAfter(_clock().add(renewBefore))) return;
    await _register();
  });

  /// Registers now, because the server has turned the current key down.
  Future<void> renew() => _once(_register);

  Future<void> _once(Future<void> Function() run) =>
      _inFlight ??= run().whenComplete(() => _inFlight = null);

  Future<void> _register() async {
    final (challengeError, envelope) = await _requestChallenge();
    final challenge = envelope?.data;
    if (challengeError != null || challenge == null) return;
    if (challenge.id.isEmpty || challenge.challenge.isEmpty) return;

    final key = await _keys.create(challenge.challenge);
    if (key == null) return;
    final bound = DeviceKeyBinding.bound(challenge.challenge, key.publicKey);
    final proof = await _attestor.proof(bound);
    if (proof == null) return;

    final (verifyError, tokenEnvelope) = await _verify(
      platform: proof.platform,
      challengeId: challenge.id,
      keyId: proof.keyId,
      assertion: proof.assertion,
      integrityToken: proof.integrityToken,
      deviceKey: key.publicKey,
      keyAttestation: key.attestationChain,
    );
    final token = tokenEnvelope?.data;
    if (verifyError != null || token == null || !token.registeredKey) return;
    await _keys.commit(_clock().add(token.deviceKeyExpiresIn));
    store.save(token);
  }
}
