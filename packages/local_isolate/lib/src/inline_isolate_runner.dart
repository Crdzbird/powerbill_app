import 'dart:async';

import 'package:local_isolate/src/isolate_runner.dart';

/// An [IsolateRunner] that always runs work on the calling isolate.
///
/// The default for tests. A real isolate makes a test non-deterministic in
/// ordering and forces every message and result to be sendable, which turns a
/// failure in the code under test into a confusing serialisation error
/// somewhere else.
///
/// It is also the correct choice wherever isolates are unavailable.
final class InlineIsolateRunner implements IsolateRunner {
  /// Creates the inline runner.
  const InlineIsolateRunner();

  @override
  Future<R> run<M, R>(
    FutureOr<R> Function(M message) task,
    M message, {
    int cost = 0,
  }) async => await task(message);

  @override
  Future<R> runHeavy<R>(FutureOr<R> Function() task) async => await task();
}
