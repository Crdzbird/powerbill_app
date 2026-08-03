import 'dart:typed_data';

import 'package:remote_powerbill/src/client/signing/app_signer.dart';

/// What runs when no signing key is configured: nothing.
///
/// Deliberately not a signer that produces a wrong signature, and not a throw.
/// A build without the key — a local run against a stub, a test, a fork
/// without access to it — should reach an API that does not require signing
/// and behave exactly as it did before appauth existed.
final class UnsignedAppSigner implements AppSigner {
  /// Creates the no-op signer.
  const UnsignedAppSigner();

  @override
  Map<String, String> headersFor({
    required String method,
    required String requestUri,
    required Uint8List body,
    required int timestamp,
  }) => const {};
}
