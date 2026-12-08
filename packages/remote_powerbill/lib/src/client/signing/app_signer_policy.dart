import 'dart:convert';
import 'dart:typed_data';

import 'package:logging/logging.dart';
import 'package:remote_powerbill/src/client/signing/app_signer.dart';
import 'package:remote_powerbill/src/client/signing/cb1_app_signer.dart';
import 'package:remote_powerbill/src/client/signing/unsigned_app_signer.dart';

/// Decides which signer a build is allowed to use.
///
/// The production key id belongs to release builds only, and every other
/// key id to everything else. A debug or profile build handed the
/// production key signs nothing, so the key the store builds carry never
/// sits in a build someone is stepping through, and the production API,
/// which trusts no other key, answers it as an unsigned client. A release
/// build handed a development key refuses it the same way.
///
/// A missing, malformed or wrong-length key also falls back to unsigned
/// rather than throwing: an exception here would take the app down at
/// launch over a build-time typo.
abstract final class AppSignerPolicy {
  /// The key id release builds sign with.
  static const productionKeyId = 'prod';

  static final _log = Logger('AppSignerPolicy');

  /// The signer for [key] (base64) named [keyId], under the rule above.
  static AppSigner choose({
    required String key,
    required String keyId,
    required bool isRelease,
  }) {
    if (key.isEmpty || keyId.isEmpty) return const UnsignedAppSigner();
    if (isRelease != (keyId == productionKeyId)) {
      _log.warning(
        'Refusing signing key "$keyId" in a '
        '${isRelease ? 'release' : 'non-release'} build; requests go unsigned.',
      );
      return const UnsignedAppSigner();
    }
    final bytes = _decode(key);
    if (bytes == null) {
      _log.warning('Signing key "$keyId" is malformed; requests go unsigned.');
      return const UnsignedAppSigner();
    }
    return Cb1AppSigner(secretKey: bytes, keyId: keyId);
  }

  static Uint8List? _decode(String key) {
    try {
      final bytes = base64Decode(key);
      if (bytes.length != Cb1AppSigner.secretKeyLength) return null;
      return bytes;
    } on FormatException {
      return null;
    }
  }
}
