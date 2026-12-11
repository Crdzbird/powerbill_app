/// Registers the device key again on behalf of the signing interceptors, no
/// more often than once per cooldown.
///
/// The client exists before the `AttestService` that registers its key,
/// because the service talks to the server through the client. The app sets
/// [register] to the service's renew once both exist. Left unset, as in a
/// background engine that never attests, a renewal does nothing.
final class DeviceKeyRenewal {
  /// Creates an unbound renewal on [clock] that runs at most once per
  /// [cooldown].
  factory DeviceKeyRenewal({
    DateTime Function()? clock,
    Duration cooldown,
  }) = DeviceKeyRenewal._;

  DeviceKeyRenewal._({
    DateTime Function()? clock,
    this._cooldown = defaultCooldown,
  }) : _clock = clock ?? DateTime.now;

  /// The least time between two registrations started from here.
  static const defaultCooldown = Duration(minutes: 1);

  final DateTime Function() _clock;
  final Duration _cooldown;
  Future<void>? _inFlight;
  DateTime? _lastStarted;

  /// What registers the key. Null until the app sets it.
  Future<void> Function()? register;

  /// Registers again and completes when that is done. Callers arriving while
  /// a registration runs share it. Within the cooldown of the last one it
  /// completes at once, so a device that cannot register is not sent to the
  /// server on every request.
  Future<void> renew() {
    final running = _inFlight;
    if (running != null) return running;
    final register = this.register;
    final now = _clock();
    final last = _lastStarted;
    if (register == null) return Future<void>.value();
    if (last != null && now.difference(last) < _cooldown) {
      return Future<void>.value();
    }
    _lastStarted = now;
    return _inFlight = register().whenComplete(() => _inFlight = null);
  }
}
