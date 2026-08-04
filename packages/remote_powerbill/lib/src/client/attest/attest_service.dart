
import 'dart:async';
import 'package:remote_powerbill/src/client/attest/attest_store.dart';
import 'package:remote_powerbill/src/client/attest/device_attestor.dart';
import 'package:remote_powerbill/src/models/api_envelope.dart';
import 'package:remote_powerbill/src/models/api_error.dart';
import 'package:remote_powerbill/src/models/attest_challenge.dart';
import 'package:remote_powerbill/src/models/attest_token.dart';

/// Runs challenge → platform proof → verify, and keeps the result.
///
/// Never throws and never blocks anything. Attestation is a strengthening
/// step: when it works the app sends a token, and when it does not — an
/// unconfigured server answering 503, a Simulator, an old OS, no network — the
/// app carries on exactly as it did before. Prices are public data, and a
/// device that cannot prove itself still deserves them.
class AttestService {
  /// Creates the service.
  AttestService({
    required Future<(ApiError?, ApiEnvelope<AttestChallenge>?)> Function()
    requestChallenge,
    required Future<(ApiError?, ApiEnvelope<AttestToken>?)> Function({
      required String platform,
      required String challengeId,
      String? keyId,
      String? assertion,
      String? integrityToken,
    })
    verify,
    required DeviceAttestor attestor,
    AttestStore? store,
  }) : _requestChallenge = requestChallenge,
       _verify = verify,
       _attestor = attestor,
       store = store ?? AttestStore();

  final Future<(ApiError?, ApiEnvelope<AttestChallenge>?)> Function()
  _requestChallenge;
  final Future<(ApiError?, ApiEnvelope<AttestToken>?)> Function({
    required String platform,
    required String challengeId,
    String? keyId,
    String? assertion,
    String? integrityToken,
  })
  _verify;
  final DeviceAttestor _attestor;

  /// Where the resulting token lives.
  final AttestStore store;

  Future<void>? _inFlight;

  /// Attests once, coalescing concurrent callers.
  ///
  /// Two screens loading at once would otherwise each burn a challenge, and
  /// each App Attest assertion costs a real round trip to Apple.
  Future<void> ensure() {
    if (store.token != null) return Future.value();
    return _inFlight ??= _run().whenComplete(() => _inFlight = null);
  }

  Future<void> _run() async {
    final (challengeError, challengeEnvelope) = await _requestChallenge();
    // 503 until attestation is configured server-side. Expected, not an error
    // worth surfacing.
    if (challengeError != null || challengeEnvelope == null) return;

    final challenge = challengeEnvelope.data;
    if (challenge.id.isEmpty || challenge.challenge.isEmpty) return;

    // Bound to the challenge bytes, never to the id: the id is only how the
    // server finds the challenge again.
    final proof = await _attestor.proof(challenge.challenge);
    if (proof == null) return;

    final (verifyError, tokenEnvelope) = await _verify(
      platform: proof.platform,
      challengeId: challenge.id,
      keyId: proof.keyId,
      assertion: proof.assertion,
      integrityToken: proof.integrityToken,
    );
    if (verifyError != null || tokenEnvelope == null) return;

    store.save(tokenEnvelope.data);
  }
}
