import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// Begins attesting this install once the app is on screen, without waiting
/// for it.
///
/// Deliberately fire-and-forget. Attestation strengthens later requests; it is
/// not a precondition for any of them, and a device that cannot prove itself
/// still deserves electricity prices. Awaiting this at startup would put an
/// Apple round trip in front of the first frame and would brick the app
/// against a server that has attestation switched off.
///
/// Not started at launch either. A challenge, a device proof and a verify
/// used to go out beside the first price fetch and compete with it for the
/// radio. They now wait for the first frame and the fetches it starts; see
/// [attestWhenSettled].
///
/// The registered key lands in [client]'s own key store, so requests made
/// before this finishes simply go unsigned. When the server turns a signed
/// request down, the client's interceptors renew the key through
/// [PowerbillApiClient.renewal] and send the request once more; if that is
/// not enough, [AttestRecovery] keeps registering in the background rather
/// than leaving the install unsigned until relaunch.
void startAttestation(PowerbillApiClient client) {
  final service = AttestService(
    requestChallenge: client.attestChallenge,
    verify: client.attestVerify,
    attestor: const PlatformAttestor(),
    keys: client.deviceKeys,
    store: client.attestStore,
  );
  client.renewal.register = service.renew;
  AttestRecovery(service: service).listen();
  unawaited(
    attestWhenSettled(
      firstFrame: WidgetsBinding.instance.waitUntilFirstFrameRasterized,
      attest: service.ensure,
    ),
  );
}

/// Runs [attest] once [firstFrame] is done and a further [settle] has passed.
///
/// The settle is for the first prices: the screens start fetching while the
/// first frame is built, and a couple of seconds lets those answers come back
/// before attestation's three round trips begin.
Future<void> attestWhenSettled({
  required Future<void> firstFrame,
  required Future<void> Function() attest,
  Duration settle = const Duration(seconds: 2),
}) async {
  await firstFrame;
  await Future<void>.delayed(settle);
  await attest();
}
