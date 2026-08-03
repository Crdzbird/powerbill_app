import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:ed25519_edwards/ed25519_edwards.dart' as ed;
import 'package:remote_powerbill/src/client/signing/app_signer.dart';

/// Signs the server's canonical string with the app's Ed25519 private key:
///
/// ```text
/// METHOD \n REQUEST_URI \n UNIX_TIMESTAMP \n hex(sha256(body))
/// ```
///
/// Every part is byte-exact. The server rebuilds this string from what it
/// received and compares signatures, so a re-ordered query string or a body
/// re-encoded with different whitespace fails as a forgery rather than as a
/// mismatch it can explain.
final class Ed25519AppSigner implements AppSigner {
  /// Creates the signer over a 64-byte Ed25519 private key.
  Ed25519AppSigner({required Uint8List privateKey})
    : _key = ed.PrivateKey(privateKey);

  /// Builds a signer from the base64 key given at build time, or null when
  /// there is none — which is the signal to run unsigned rather than to fail.
  ///
  /// A malformed key returns null too. A key that cannot be parsed would
  /// otherwise throw out of the client's constructor and take the whole app
  /// down at launch, which is a poor trade for a build-time typo.
  static Ed25519AppSigner? fromBase64(String? encoded) {
    if (encoded == null || encoded.isEmpty) return null;
    try {
      final bytes = base64Decode(encoded);
      if (bytes.length != ed.PrivateKeySize) return null;
      return Ed25519AppSigner(privateKey: Uint8List.fromList(bytes));
    } on FormatException {
      return null;
    }
  }

  final ed.PrivateKey _key;

  @override
  Map<String, String> headersFor({
    required String method,
    required String requestUri,
    required Uint8List body,
    required int timestamp,
  }) {
    final canonical = '$method\n$requestUri\n$timestamp\n${_bodyField(body)}';
    final signature = ed.sign(_key, Uint8List.fromList(utf8.encode(canonical)));
    return {
      'X-App-Signature': base64Encode(signature),
      'X-App-Timestamp': '$timestamp',
    };
  }

  /// Lowercase hex of the body digest. An empty body still hashes — the
  /// server hashes empty too, so a GET signs the digest of no bytes rather
  /// than skipping the field.
  String _bodyField(Uint8List body) {
    final buffer = StringBuffer();
    for (final byte in sha256.convert(body).bytes) {
      buffer.write(byte.toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }
}
