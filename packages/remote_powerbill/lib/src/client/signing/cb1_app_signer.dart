import 'dart:convert';
import 'dart:typed_data';

import 'package:cipherbird/cipherbird.dart';
import 'package:crypto/crypto.dart';
import 'package:remote_powerbill/src/client/signing/app_signer.dart';

/// Signs each request as a CipherBird cb1.public token: PASETO v4.public in
/// shape, with the Ed25519 + ML-DSA-65 hybrid signature.
///
/// The token's message is `{"ts":N}` and its footer `{"kid":ID}`, both byte
/// exact. The request itself is bound as the implicit assertion:
///
/// ```text
/// METHOD \n REQUEST_URI \n UNIX_TIMESTAMP \n hex(sha256(body))
/// ```
///
/// The implicit assertion is signed but never sent. The server rebuilds it
/// from the request it received, so a token lifted from one request fails
/// on every other one, and a re-ordered query or re-encoded body fails as a
/// forgery rather than as a mismatch it can explain.
final class Cb1AppSigner implements AppSigner {
  /// Creates the signer over a hybrid secret key, named [keyId] for the
  /// server. The engine defaults to the process-wide CipherBird.
  Cb1AppSigner({
    required this._secretKey,
    required String keyId,
    this._engine,
  }) : _footer = utf8.encode(jsonEncode({'kid': keyId}));

  /// Length of a CipherBird hybrid secret key: Ed25519 64 + ML-DSA-65 4032.
  static const secretKeyLength = 4096;

  /// The header that carries the token.
  static const tokenHeader = 'X-App-Token';

  /// The header that carries the timestamp the token was made for.
  static const timestampHeader = 'X-App-Timestamp';

  final Uint8List _secretKey;
  final Uint8List _footer;
  final CipherBird? _engine;

  /// The implicit assertion for one request, exactly as the server builds it.
  static String canonical({
    required String method,
    required String requestUri,
    required int timestamp,
    required Uint8List body,
  }) => '$method\n$requestUri\n$timestamp\n${sha256.convert(body)}';

  @override
  Map<String, String> headersFor({
    required String method,
    required String requestUri,
    required Uint8List body,
    required int timestamp,
  }) {
    final implicit = canonical(
      method: method,
      requestUri: requestUri,
      timestamp: timestamp,
      body: body,
    );
    final token = (_engine ?? CipherBird.instance).cb1PublicSign(
      _secretKey,
      utf8.encode('{"ts":$timestamp}'),
      footer: _footer,
      implicit: utf8.encode(implicit),
    );
    return {tokenHeader: token, timestampHeader: '$timestamp'};
  }
}
