/// Shares one running lookup between every caller that asks for the same key
/// while it is still running.
///
/// The entry is dropped the moment the lookup settles, whether it succeeded
/// or failed, so this coalesces callers that overlap and remembers nothing
/// afterwards. Three cards that each ask which day it is on an empty cache
/// send one request between them rather than three.
final class InFlight<K, V> {
  /// Creates a register with nothing running.
  factory InFlight() = InFlight<K, V>._;

  InFlight._();

  final Map<K, Future<V>> _running = {};

  /// The lookup already running for [key], or a new one begun by [start].
  Future<V> run(K key, Future<V> Function() start) {
    if (_running[key] case final running?) return running;
    final started = start().whenComplete(() => _forget(key));
    _running[key] = started;
    return started;
  }

  /// Not `remove`, which returns the removed lookup: `whenComplete` would
  /// then wait for it, and the lookup would wait on itself forever.
  void _forget(K key) => _running.removeWhere((running, _) => running == key);
}
