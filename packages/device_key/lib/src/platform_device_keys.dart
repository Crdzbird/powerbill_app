import 'package:device_key/src/device_key.dart';
import 'package:device_key/src/device_keys.dart';
import 'package:device_key/src/pending_device_key.dart';
import 'package:flutter/services.dart';

/// The key store behind the native halves: the Secure Enclave on iOS, the
/// Android Keystore on Android.
///
/// Holds the current key in memory once read, because every request asks for
/// it, and forgets it when a commit replaces it.
final class PlatformDeviceKeys implements DeviceKeys {
  /// Creates a store over [channel].
  factory PlatformDeviceKeys({MethodChannel channel}) = PlatformDeviceKeys._;

  PlatformDeviceKeys._({this._channel = defaultChannel});

  /// The one store the app's engine shares, so a commit is seen by every
  /// signer at once.
  static final PlatformDeviceKeys shared = PlatformDeviceKeys();

  /// The channel the native halves answer on.
  static const MethodChannel defaultChannel = MethodChannel(
    'ni.devotion.powerbill/device_key',
  );

  final MethodChannel _channel;
  Future<DeviceKey?>? _current;

  @override
  Future<DeviceKey?> current() => _current ??= _read();

  @override
  Future<PendingDeviceKey?> create(Uint8List challenge) async {
    final map = await _call<Map<Object?, Object?>>('create', {
      'challenge': challenge,
    });
    final publicKey = map?['public_key'];
    if (publicKey is! Uint8List) return null;
    final chain = map?['attestation_chain'];
    return PendingDeviceKey(
      publicKey: publicKey,
      attestationChain: chain is List
          ? chain.whereType<Uint8List>().toList()
          : const [],
    );
  }

  @override
  Future<bool> commit(DateTime expiresAt) async {
    final done = await _call<bool>('commit', {
      'expires_at': expiresAt.millisecondsSinceEpoch,
    });
    _current = null;
    return done ?? false;
  }

  @override
  Future<Uint8List?> sign(Uint8List message) =>
      _call<Uint8List>('sign', {'message': message});

  Future<DeviceKey?> _read() async {
    final map = await _call<Map<Object?, Object?>>('current');
    final publicKey = map?['public_key'];
    if (publicKey is! Uint8List) {
      _current = null;
      return null;
    }
    final expires = map?['expires_at'];
    return DeviceKey(
      publicKey: publicKey,
      expiresAt: expires is int
          ? DateTime.fromMillisecondsSinceEpoch(expires)
          : null,
    );
  }

  Future<T?> _call<T>(String method, [Map<String, Object?>? arguments]) async {
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }
}
