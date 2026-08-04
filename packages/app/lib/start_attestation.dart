import 'dart:async';

import 'package:remote_powerbill/remote_powerbill.dart';

/// Begins attesting this install, without waiting for it.
///
/// Deliberately fire-and-forget. Attestation strengthens later requests; it is
/// not a precondition for any of them, and a device that cannot prove itself
/// still deserves electricity prices. Awaiting this at startup would put an
/// Apple round trip in front of the first frame and would brick the app
/// against a server that has attestation switched off.
///
/// The token lands in [client]'s own store, which its interceptor reads, so
/// requests made before this finishes simply go without one.
void startAttestation(PowerbillApiClient client) {
  unawaited(
    AttestService(
      requestChallenge: client.attestChallenge,
      verify: client.attestVerify,
      attestor: const PlatformAttestor(),
      store: client.attestStore,
    ).ensure(),
  );
}
