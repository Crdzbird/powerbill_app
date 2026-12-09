import 'dart:typed_data';

import 'package:device_key/device_key.dart';

/// An in-memory key store: one fixed key, which a commit makes current.
final class FakeDeviceKeys implements DeviceKeys {
  /// Creates the store, holding [current] when given.
  FakeDeviceKeys({this._current, this.available = true});

  /// The public key every create hands out.
  static final spki = Uint8List.fromList(List.generate(91, (i) => i));

  /// The chain every create hands out.
  static final chain = [
    Uint8List.fromList([1]),
    Uint8List.fromList([2]),
  ];

  /// Whether the device has the hardware at all.
  final bool available;

  /// Every challenge a create was asked for.
  final created = <Uint8List>[];

  /// Every message signed.
  final signed = <Uint8List>[];

  DeviceKey? _current;

  @override
  Future<DeviceKey?> current() async => _current;

  @override
  Future<PendingDeviceKey?> create(Uint8List challenge) async {
    if (!available) return null;
    created.add(challenge);
    return PendingDeviceKey(publicKey: spki, attestationChain: chain);
  }

  @override
  Future<bool> commit(DateTime expiresAt) async {
    _current = DeviceKey(publicKey: spki, expiresAt: expiresAt);
    return true;
  }

  @override
  Future<Uint8List?> sign(Uint8List message) async {
    if (_current == null) return null;
    signed.add(message);
    return Uint8List.fromList([0x30, 0x01, 0xff]);
  }
}
