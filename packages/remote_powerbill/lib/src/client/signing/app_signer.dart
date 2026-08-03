import 'dart:typed_data';

/// The app-authenticity seam: turns one outgoing request into its signature
/// headers.
///
/// Production signs with Ed25519; when no key is configured the unsigned
/// implementation returns nothing and the app talks to the API exactly as it
/// did before any of this existed.
// Single-method by design: it mirrors the server's one appauth check.
// ignore: one_member_abstracts
abstract interface class AppSigner {
  /// Signature headers for a request, or empty when signing is off.
  ///
  /// [requestUri] is the path plus query exactly as it goes on the wire —
  /// the server rebuilds the same string and any difference, including a
  /// re-ordered query, is a failed signature rather than a helpful error.
  Map<String, String> headersFor({
    required String method,
    required String requestUri,
    required Uint8List body,
    required int timestamp,
  });
}
