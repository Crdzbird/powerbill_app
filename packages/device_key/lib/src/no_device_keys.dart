import 'dart:typed_data';

import 'package:device_key/src/device_key.dart';
import 'package:device_key/src/device_keys.dart';
import 'package:device_key/src/pending_device_key.dart';

/// The store for places with no secure hardware to reach: tests and hosts
/// without the plugin. Holds nothing and signs nothing.
final class NoDeviceKeys implements DeviceKeys {
  /// Creates the empty store.
  const factory NoDeviceKeys() = NoDeviceKeys._;

  const NoDeviceKeys._();

  @override
  Future<DeviceKey?> current() async => null;

  @override
  Future<PendingDeviceKey?> create(Uint8List challenge) async => null;

  @override
  Future<bool> commit(DateTime expiresAt) async => false;

  @override
  Future<Uint8List?> sign(Uint8List message) async => null;
}
