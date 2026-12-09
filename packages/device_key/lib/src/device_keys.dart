import 'dart:typed_data';

import 'package:device_key/src/device_key.dart';
import 'package:device_key/src/pending_device_key.dart';

/// The secure-hardware key store, as the app sees it.
///
/// Every method answers null or false where the device has no such hardware,
/// so callers carry on unsigned instead of failing.
abstract interface class DeviceKeys {
  /// The key requests are signed with, or null before one is registered.
  Future<DeviceKey?> current();

  /// A key for a registration bound to [challenge].
  ///
  /// Android makes a new key every time, attested against [challenge]. iOS
  /// returns the key it already holds, or makes the first one.
  Future<PendingDeviceKey?> create(Uint8List challenge);

  /// Makes the key from the last [create] the current one, registered until
  /// [expiresAt].
  Future<bool> commit(DateTime expiresAt);

  /// The DER ECDSA P-256 SHA-256 signature of [message] by the current key.
  Future<Uint8List?> sign(Uint8List message);
}
