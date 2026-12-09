import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// The install's registered signing key: its public half and until when the
/// server accepts it.
final class DeviceKey {
  /// Creates a key from its DER SubjectPublicKeyInfo.
  const factory DeviceKey({
    required Uint8List publicKey,
    DateTime? expiresAt,
  }) = DeviceKey._;

  const DeviceKey._({required this.publicKey, this.expiresAt});

  /// The public key as DER SubjectPublicKeyInfo.
  final Uint8List publicKey;

  /// When the server stops accepting the key, or null when it was never
  /// registered.
  final DateTime? expiresAt;

  /// How the server names the key: base64url, unpadded, of SHA-256 over
  /// [publicKey].
  String get id => idOf(publicKey);

  /// The id of [publicKey].
  static String idOf(Uint8List publicKey) =>
      base64Url.encode(sha256.convert(publicKey).bytes).replaceAll('=', '');
}
