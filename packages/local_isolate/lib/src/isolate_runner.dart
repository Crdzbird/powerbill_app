import 'dart:async';

/// The off-thread execution seam.
///
/// Injectable so production hands expensive work to a background isolate
/// while tests run it inline and in order. Work that cannot be substituted
/// cannot be tested: a `compute` call buried in a datasource turns every test
/// that touches it into an async, non-deterministic one.
abstract interface class IsolateRunner {
  /// Runs [task] with [message], moving to a background isolate only when
  /// [cost] says it is worth the hop.
  ///
  /// [task] must be a top-level or static function — a closure cannot cross
  /// an isolate boundary — and [message] and `R` must both be sendable.
  ///
  /// [cost] is the size of the payload in bytes, or 0 when unknown. It is a
  /// hint, not a promise: an implementation may run everything inline.
  Future<R> run<M, R>(
    FutureOr<R> Function(M message) task,
    M message, {
    int cost,
  });

  /// Runs [task] off-thread as a closure, for work that builds its own state
  /// inside the isolate and so has nothing to send in.
  ///
  /// Always off-thread, except on the web, where there are no isolates.
  Future<R> runHeavy<R>(FutureOr<R> Function() task);
}
