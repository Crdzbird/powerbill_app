import 'package:remote_powerbill/src/models/attest_token.dart';

/// Holds the current attestation token.
///
/// In memory only, and deliberately. The token is short-lived and bound to a
/// challenge the server has already spent, so persisting it across launches
/// would keep something that is very likely expired and never useful — and it
/// is a bearer credential, which is not worth writing to disk to save one
/// round trip.
class AttestStore {
  /// Creates an empty store.
  AttestStore({DateTime Function()? clock}) : _clock = clock ?? DateTime.now;

  final DateTime Function() _clock;
  final List<void Function()> _clearListeners = [];
  AttestToken? _token;
  DateTime? _expiresAt;

  /// Calls [listener] after every [clear], e.g. to attest again.
  void addClearListener(void Function() listener) =>
      _clearListeners.add(listener);

  /// Keeps [token] and works out when it stops being usable.
  void save(AttestToken token) {
    if (!token.isUsable) return;
    _token = token;
    _expiresAt = _clock().add(token.expiresIn);
  }

  /// The token to send, or null when there is none or it has aged out.
  ///
  /// Expiry is checked with a margin. A token that passes here and expires
  /// mid-flight comes back as a rejection, and the whole point of attaching it
  /// is to avoid that.
  String? get token {
    final expiry = _expiresAt;
    if (_token == null || expiry == null) return null;
    if (!_clock().add(const Duration(seconds: 30)).isBefore(expiry)) {
      _token = null;
      _expiresAt = null;
      return null;
    }
    return _token!.token;
  }

  /// The tier of the held token, for routes that demand a minimum.
  String? get tier => token == null ? null : _token?.tier;

  /// Drops whatever is held, e.g. after the server rejects it, and tells
  /// every listener.
  void clear() {
    _token = null;
    _expiresAt = null;
    for (final listener in List.of(_clearListeners)) {
      listener();
    }
  }
}
