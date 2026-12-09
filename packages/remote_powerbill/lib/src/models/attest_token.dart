/// A short-lived token proving the app is a genuine install.
class AttestToken {
  /// Creates a token.
  const AttestToken({
    required this.token,
    required this.expiresIn,
    this.platform,
    this.tier,
    this.deviceKeyId,
    this.deviceKeyExpiresIn = Duration.zero,
  });

  /// Parses the API's shape.
  factory AttestToken.fromMap(Map<String, dynamic> map) => AttestToken(
    token: map['attest_token']?.toString() ?? '',
    expiresIn: Duration(
      seconds: int.tryParse(map['expires_in']?.toString() ?? '') ?? 0,
    ),
    platform: map['platform']?.toString(),
    tier: map['tier']?.toString(),
    deviceKeyId: map['device_key_id']?.toString(),
    deviceKeyExpiresIn: Duration(
      seconds:
          int.tryParse(map['device_key_expires_in']?.toString() ?? '') ?? 0,
    ),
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

  /// The id the server registered the device key under, or null when the
  /// request carried no key or the server does not register keys.
  final String? deviceKeyId;

  /// How long the server accepts the registered device key.
  final Duration deviceKeyExpiresIn;

  /// Whether the server registered a device key.
  bool get registeredKey =>
      deviceKeyId != null && deviceKeyExpiresIn > Duration.zero;

  /// Whether there is anything worth sending.
  bool get isUsable => token.isNotEmpty && expiresIn > Duration.zero;
}
