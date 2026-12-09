import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:device_key/device_key.dart';
import 'package:remote_powerbill/src/client/signing/app_signer.dart';

/// Signs each request with the install's hardware-held key.
///
/// The signed message names the request exactly, so a signature lifted from
/// one request fails on every other:
///
/// ```text
/// powerbill-request-v1
/// METHOD
/// REQUEST_URI
/// TIMESTAMP
/// hex(sha256(body))
/// ```
///
/// Before a key is registered there is nothing to sign with, and the request
/// goes out without the headers.
final class DeviceKeySigner implements AppSigner {
  /// Creates a signer over [keys].
  const factory DeviceKeySigner({required DeviceKeys keys}) = DeviceKeySigner._;

  const DeviceKeySigner._({required this._keys});

  /// The header that names the key.
  static const keyHeader = 'X-Device-Key';

  /// The header that carries the timestamp the signature covers.
  static const timestampHeader = 'X-Device-Timestamp';

  /// The header that carries the signature.
  static const signatureHeader = 'X-Device-Signature';

  final DeviceKeys _keys;

  /// The message signed for one request, exactly as the server rebuilds it.
  static String message({
    required String method,
    required String requestUri,
    required int timestamp,
    required Uint8List body,
  }) =>
      'powerbill-request-v1\n$method\n$requestUri\n$timestamp\n'
      '${sha256.convert(body)}';

  @override
  Future<Map<String, String>> headersFor({
    required String method,
    required String requestUri,
    required Uint8List body,
    required int timestamp,
  }) async {
    final key = await _keys.current();
    if (key == null) return const {};
    final text = message(
      method: method,
      requestUri: requestUri,
      timestamp: timestamp,
      body: body,
    );
    final signature = await _keys.sign(utf8.encode(text));
    if (signature == null) return const {};
    return {
      keyHeader: key.id,
      timestampHeader: '$timestamp',
      signatureHeader: base64Url.encode(signature).replaceAll('=', ''),
    };
  }
}
