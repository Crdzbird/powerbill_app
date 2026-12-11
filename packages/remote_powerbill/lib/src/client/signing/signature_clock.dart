/// Hands out strictly increasing unix seconds for request signatures.
///
/// Two identical requests inside one wall-clock second would sign the same
/// message, and the server would reject the second as a replay. Bumping past
/// the last value keeps a rapid retry distinguishable.
final class SignatureClock {
  /// Creates the clock over [now], the wall clock unless given.
  factory SignatureClock({DateTime Function()? now}) = SignatureClock._;

  SignatureClock._({DateTime Function()? now}) : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  int _last = 0;

  /// The next timestamp, always above the previous one.
  int next() {
    final seconds = _now().millisecondsSinceEpoch ~/ 1000;
    final bumped = _last + 1;
    return _last = seconds > bumped ? seconds : bumped;
  }
}
