import 'dart:typed_data';

/// The app-authenticity seam: turns one outgoing request into its signature
/// headers.
abstract interface class AppSigner {
  /// Signature headers for a request, or empty when there is nothing to sign
  /// with.
  ///
  /// [requestUri] is the path plus query exactly as it goes on the wire. The
  /// server rebuilds the same string, and any difference, a re-ordered query
  /// included, fails the signature.
  Future<Map<String, String>> headersFor({
    required String method,
    required String requestUri,
    required Uint8List body,
    required int timestamp,
  });
}
