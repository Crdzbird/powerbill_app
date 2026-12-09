import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// What a registration proves: the server's challenge and the device key,
/// hashed together, so the platform's proof vouches for this one key.
abstract final class DeviceKeyBinding {
  static final List<int> _domain = utf8.encode('powerbill-device-key-v1');

  /// SHA-256 over the domain, a zero byte, [challenge] and [publicKey].
  static Uint8List bound(Uint8List challenge, Uint8List publicKey) =>
      Uint8List.fromList(
        sha256.convert([..._domain, 0, ...challenge, ...publicKey]).bytes,
      );
}
