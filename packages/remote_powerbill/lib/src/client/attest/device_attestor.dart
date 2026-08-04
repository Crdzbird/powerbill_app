import 'dart:typed_data';

/// A platform proof that this is a genuine install.
///
/// Apple's App Attest and Play Integrity produce different shapes — a key id
/// plus an assertion on iOS, a single token on Android — so the result carries
/// whichever the platform gave and the caller forwards it verbatim.
class DeviceProof {
  /// Creates a proof.
  const DeviceProof({
    required this.platform,
    this.keyId,
    this.assertion,
    this.integrityToken,
  });

  /// `ios` or `android`, as the server names them.
  final String platform;

  /// App Attest key id.
  final String? keyId;

  /// App Attest assertion over the challenge.
  final String? assertion;

  /// Play Integrity token.
  final String? integrityToken;
}

/// Produces a [DeviceProof] bound to a server challenge.
///
/// The seam exists because neither platform can be exercised where this code
/// is usually run: App Attest refuses on the Simulator and Play Integrity
/// needs a Play-signed build. Everything above this line is therefore testable
/// without either.
// One method, but it has real and fake implementations and is the seam the
// whole flow is built around.
// ignore: one_member_abstracts
abstract interface class DeviceAttestor {
  /// Proves this install against [challenge], or returns null when the
  /// platform cannot — an old OS, an emulator, a sideloaded build.
  ///
  /// Null is an ordinary outcome, not an error. The app is expected to work
  /// unattested; a device that cannot attest still deserves electricity
  /// prices.
  Future<DeviceProof?> proof(Uint8List challenge);
}

/// The attestor for platforms with nothing to offer.
class UnavailableAttestor implements DeviceAttestor {
  /// Creates it.
  const UnavailableAttestor();

  @override
  Future<DeviceProof?> proof(Uint8List challenge) async => null;
}
