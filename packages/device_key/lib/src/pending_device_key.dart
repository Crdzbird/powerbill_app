import 'dart:typed_data';

/// A key made for a registration that the server has not accepted yet.
final class PendingDeviceKey {
  /// Creates a pending key.
  const factory PendingDeviceKey({
    required Uint8List publicKey,
    List<Uint8List> attestationChain,
  }) = PendingDeviceKey._;

  const PendingDeviceKey._({
    required this.publicKey,
    this.attestationChain = const [],
  });

  /// The public key as DER SubjectPublicKeyInfo.
  final Uint8List publicKey;

  /// Android's key attestation certificates, leaf first, as DER. Empty on
  /// iOS, where App Attest vouches for the key instead.
  final List<Uint8List> attestationChain;
}
