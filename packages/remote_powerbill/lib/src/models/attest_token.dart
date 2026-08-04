/// A short-lived token proving the app is a genuine install.
class AttestToken {
  /// Creates a token.
  const AttestToken({
    required this.token,
    required this.expiresIn,
    this.platform,
    this.tier,
  });

  /// Parses the API's shape.
  factory AttestToken.fromMap(Map<String, dynamic> map) => AttestToken(
    token: map['attest_token']?.toString() ?? '',
    expiresIn: Duration(
      seconds: int.tryParse(map['expires_in']?.toString() ?? '') ?? 0,
    ),
    platform: map['platform']?.toString(),
    tier: map['tier']?.toString(),
  );

  /// The value sent as `X-Attest-Token`.
  final String token;

  /// How long the server will honour it.
  final Duration expiresIn;

  /// Which platform proved it.
  final String? platform;

  /// `dev`, `standard` or `strong`. A route may demand a minimum, so this is
  /// carried rather than discarded — a token can be valid and still too weak.
  final String? tier;

  /// Whether there is anything worth sending.
  bool get isUsable => token.isNotEmpty && expiresIn > Duration.zero;
}
