import 'dart:async';

import 'package:remote_powerbill/src/client/attest/attest_service.dart';

/// Attests again, with growing pauses, after the server turns a request down
/// for want of a valid token.
///
/// The interceptor drops the token on a 401, whether it had expired or was
/// never there. Before this nothing asked for a new one, so the install went
/// on unattested until the next launch. Now a clear starts one run through
/// the pauses, [defaultBackoff] unless told otherwise, which stops at the
/// first attempt that yields a token. Clears that arrive while a run is under
/// way join it rather than start another, so a burst of rejected requests
/// costs one challenge at a time.
final class AttestRecovery {
  /// Recovers the token of `service`, waiting out each `backoff` in turn.
  factory AttestRecovery({
    required AttestService service,
    List<Duration> backoff,
    Future<void> Function(Duration) wait,
  }) = AttestRecovery._;

  AttestRecovery._({
    required this._service,
    this._backoff = defaultBackoff,
    this._wait = _pause,
  });

  /// The pauses before each attempt: soon, then less and less often.
  static const List<Duration> defaultBackoff = [
    Duration(seconds: 5),
    Duration(seconds: 30),
    Duration(minutes: 2),
    Duration(minutes: 10),
  ];

  final AttestService _service;
  final List<Duration> _backoff;
  final Future<void> Function(Duration) _wait;
  bool _running = false;

  /// Starts recovering every time the service's token is cleared.
  void listen() => _service.store.addClearListener(_recover);

  void _recover() {
    if (_running) return;
    _running = true;
    unawaited(_retry().whenComplete(_finish));
  }

  void _finish() {
    _running = false;
  }

  Future<void> _retry() async {
    for (final pause in _backoff) {
      await _wait(pause);
      await _service.ensure();
      if (_service.store.token != null) return;
    }
  }
}

Future<void> _pause(Duration duration) => Future<void>.delayed(duration);
