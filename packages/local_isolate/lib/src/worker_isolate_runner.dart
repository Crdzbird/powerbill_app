import 'dart:async';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:local_isolate/src/compute_isolate_runner.dart';
import 'package:local_isolate/src/isolate_runner.dart';

/// An [IsolateRunner] backed by one long-lived worker isolate.
///
/// ## Why persistence, when [ComputeIsolateRunner] already hops
///
/// The hop [ComputeIsolateRunner] makes is paid per call: a spawn, a
/// teardown, and the scheduling in between — measured at roughly a tenth of
/// a millisecond per call. Irrelevant for one call; real money when the
/// same kind of work repeats thousands of times over cheap I/O: on a
/// desktop, quick-hashing 3000 small files ran 4.7× faster through one
/// persistent worker (6.6k → 30.9k files/s) because the per-call overhead
/// was most of each call.
///
/// The honest counterexample, from an on-device A/B on a Pixel 7 Pro over
/// the same corpus: ~136 files/s with per-call spawns, ~129 files/s with
/// the worker — no difference, because each file cost ~7 ms in Android's
/// scoped-storage FUSE layer and the 0.1 ms hop never mattered. Persistence
/// removes overhead; it cannot speed up the work itself. When the task is
/// I/O-bound on a slow filesystem, the lever is concurrency (several tasks
/// in flight), not this runner alone.
///
/// [run] keeps the transfer-cost threshold — persistence removes the spawn,
/// not the copy, and for a small payload the copy still costs more than the
/// work it saves. Tasks are executed in arrival order, one at a time; the
/// runner is not a pool.
///
/// Call [close] when the repeating work is done, or keep one runner for the
/// app's lifetime. On the web there are no isolates and everything runs
/// inline, matching the other runners.
final class WorkerIsolateRunner implements IsolateRunner {
  /// Creates a runner. Work whose payload is under [threshold] stays inline.
  WorkerIsolateRunner({this.threshold = ComputeIsolateRunner.defaultThreshold});

  /// Below this many bytes, [run] executes inline.
  final int threshold;

  Isolate? _isolate;
  ReceivePort? _replies;
  SendPort? _commands;
  Future<void>? _starting;
  Completer<SendPort>? _ready;
  bool _closed = false;
  int _nextId = 0;
  final Map<int, Completer<Object?>> _pending = {};

  @override
  Future<R> run<M, R>(
    FutureOr<R> Function(M message) task,
    M message, {
    int cost = 0,
  }) async {
    if (kIsWeb || cost < threshold) return await task(message);
    return await _dispatch<R>(() => task(message));
  }

  @override
  Future<R> runHeavy<R>(FutureOr<R> Function() task) async =>
      await (kIsWeb ? task() : _dispatch<R>(task));

  /// Kills the worker. Pending tasks fail with [StateError]; further calls
  /// throw one immediately.
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    // A spawn still in flight must fail too, or its awaiter hangs.
    if (_ready != null && !_ready!.isCompleted) {
      _ready!.completeError(StateError('WorkerIsolateRunner closed'));
    }
    _isolate?.kill(priority: Isolate.immediate);
    _replies?.close();
    _failAllPending();
    _isolate = null;
    _replies = null;
    _commands = null;
  }

  Future<R> _dispatch<R>(FutureOr<Object?> Function() thunk) async {
    if (_closed) throw StateError('WorkerIsolateRunner is closed');
    await (_starting ??= _spawn());
    final commands = _commands;
    if (_closed || commands == null) {
      throw StateError('WorkerIsolateRunner is closed');
    }
    final id = _nextId++;
    final completer = Completer<Object?>();
    _pending[id] = completer;
    try {
      commands.send((id, thunk));
      // Deliberately caught: SendPort.send reports an unsendable payload
      // as an ArgumentError, and this is the one place it can be turned
      // into an actionable message instead of a serialisation dump.
      // ignore: avoid_catching_errors
    } on ArgumentError catch (error) {
      // The closure dragged its surrounding scope along, and something in
      // that scope cannot cross an isolate boundary — commonly the runner
      // itself, captured by a neighbouring closure. Say so, instead of
      // leaving the VM's serialisation dump to explain it.
      _pending.remove(id);
      throw ArgumentError(
        'The task could not be sent to the worker because its closure '
        'captured unsendable state from the surrounding scope. Build the '
        'closure in a scope that only sees sendable values — e.g. a '
        'top-level helper that takes the inputs and returns the closure. '
        'Original: ${error.message}',
      );
    }
    return await completer.future as R;
  }

  Future<void> _spawn() async {
    final replies = ReceivePort();
    _replies = replies;
    final ready = Completer<SendPort>();
    _ready = ready;
    // close() may error this completer before _spawn awaits it; the eager
    // listener keeps that from surfacing as an unhandled error.
    ready.future.ignore();
    replies.listen((message) {
      if (message is SendPort) {
        if (!ready.isCompleted) ready.complete(message);
        return;
      }
      if (message == null) {
        // onExit sentinel: the worker died. Fail what was in flight and let
        // the next call spawn a fresh one.
        _failAllPending();
        _commands = null;
        _starting = null;
        return;
      }
      final (int id, Object? payload) = message as (int, Object?);
      final completer = _pending.remove(id);
      if (payload is _ErrorBox) {
        // The error surfaces as itself whenever it could cross the
        // boundary, matching the inline runner's behaviour.
        completer?.completeError(payload.error, payload.stackTrace);
      } else {
        completer?.complete(payload);
      }
    });
    final isolate = await Isolate.spawn(
      _workerMain,
      replies.sendPort,
      onExit: replies.sendPort,
      debugName: 'worker-isolate-runner',
    );
    if (_closed) {
      // close() won the race while the isolate was spawning.
      isolate.kill(priority: Isolate.immediate);
      throw StateError('WorkerIsolateRunner closed');
    }
    _isolate = isolate;
    _commands = await ready.future;
  }

  void _failAllPending() {
    final pending = List.of(_pending.values);
    _pending.clear();
    for (final completer in pending) {
      completer.completeError(StateError('WorkerIsolateRunner closed'));
    }
  }
}

final class _ErrorBox {
  const _ErrorBox(this.error, this.stackTrace);

  final Object error;
  final StackTrace? stackTrace;
}

/// The worker's side of the protocol: reply with a command port, then serve
/// `(id, thunk)` requests until killed.
Future<void> _workerMain(SendPort replyPort) async {
  final commands = ReceivePort();
  replyPort.send(commands.sendPort);
  await for (final message in commands) {
    final (int id, FutureOr<Object?> Function() thunk) =
        message as (int, FutureOr<Object?> Function());
    try {
      replyPort.send((id, await thunk()));
    } on Object catch (error, stackTrace) {
      try {
        replyPort.send((id, _ErrorBox(error, stackTrace)));
      } on Object {
        // The error itself was unsendable; a description still is.
        replyPort.send((id, _ErrorBox(StateError('$error'), null)));
      }
    }
  }
}
