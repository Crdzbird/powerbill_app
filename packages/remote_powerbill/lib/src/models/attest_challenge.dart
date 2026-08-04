import 'dart:convert';
import 'dart:typed_data';

/// A one-shot challenge the platform proof has to be bound to.
///
/// The server's own note on this is worth repeating: bind the [challenge]
/// bytes, not the [id]. The id is a lookup key so the server can find the
/// challenge again; the value is the thing being proved. Signing the id would
/// produce a proof of nothing.
class AttestChallenge {
  /// Creates a challenge.
  const AttestChallenge({
    required this.id,
    required this.challenge,
    this.expiresAt,
  });

  /// Parses the API's shape. `challenge` arrives base64 because Go's
  /// `encoding/json` renders `[]byte` that way.
  factory AttestChallenge.fromMap(Map<String, dynamic> map) => AttestChallenge(
    id: map['challenge_id']?.toString() ?? '',
    challenge: _decode(map['challenge']),
    expiresAt: DateTime.tryParse(map['expires_at']?.toString() ?? ''),
  );

  /// Lookup key echoed back on verify.
  final String id;

  /// The bytes to bind the proof to.
  final Uint8List challenge;

  /// When the server stops accepting it.
  final DateTime? expiresAt;

  static Uint8List _decode(Object? value) {
    if (value is! String || value.isEmpty) return Uint8List(0);
    try {
      return base64Decode(value);
    } on FormatException {
      return Uint8List(0);
    }
  }
}
