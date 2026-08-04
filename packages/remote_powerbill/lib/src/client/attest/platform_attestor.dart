import 'package:flutter/services.dart';
import 'package:remote_powerbill/src/client/attest/device_attestor.dart';

/// Asks the platform for a proof over the channel the native halves answer on.
///
/// Both platforms return a map or null, and null means the same thing on each:
/// this device cannot prove itself. A Simulator, an emulator, an OS too old
/// for App Attest, a sideloaded build, no Play Services, no network. None of
/// them are errors to surface — the app works unattested and prices are public
/// data.
class PlatformAttestor implements DeviceAttestor {
  /// Creates the attestor, optionally over a different [channel] for tests.
  const PlatformAttestor({MethodChannel channel = _defaultChannel})
    : _channel = channel;

  static const MethodChannel _defaultChannel = MethodChannel(
    'ni.devotion.powerbill/attest',
  );

  final MethodChannel _channel;

  @override
  Future<DeviceProof?> proof(Uint8List challenge) async {
    try {
      final response = await _channel.invokeMapMethod<String, Object?>(
        'proof',
        {'challenge': challenge},
      );
      if (response == null) return null;

      final platform = response['platform'] as String?;
      if (platform == null) return null;

      return DeviceProof(
        platform: platform,
        keyId: response['key_id'] as String?,
        assertion: response['assertion'] as String?,
        integrityToken: response['integrity_token'] as String?,
        isAttestation: response['is_attestation'] as bool? ?? false,
      );
    } on PlatformException {
      // The native side already treats every ordinary refusal as null, so
      // reaching here means something unexpected. Still not worth failing a
      // price fetch over.
      return null;
    } on MissingPluginException {
      // No native half registered — a unit test, or a platform that has none.
      return null;
    }
  }
}
