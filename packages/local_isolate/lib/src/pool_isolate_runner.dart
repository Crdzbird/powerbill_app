import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:local_isolate/src/compute_isolate_runner.dart';
import 'package:local_isolate/src/isolate_runner.dart';
import 'package:local_isolate/src/worker_isolate_runner.dart';

/// An [IsolateRunner] that spreads concurrent work across a small pool of
/// [WorkerIsolateRunner]s.
///
/// ## When a pool, when a single worker
///
/// One [WorkerIsolateRunner] executes tasks strictly in arrival order, so
/// ten calls in flight still run one at a time. That is the right shape
/// for CPU-bound work on one core's worth of budget. It is the wrong
/// shape for I/O-bound work on a slow filesystem: hashing files through
/// Android's scoped-storage FUSE layer costs ~7 ms per file, almost all
/// of it waiting, and a single lane leaves that wait unhidden. A pool of
/// [size] lanes lets [size] waits overlap — the caller issues several
/// tasks without awaiting each, and the pool spreads them.
///
/// The pool only helps callers who actually put several tasks in flight;
/// sequential await-each-call traffic lands on one lane and behaves
/// exactly like a single worker (only that lane's isolate is ever
/// spawned — lanes spawn lazily on first use).
///
/// Dispatch is least-busy: each task goes to the lane with the fewest
/// tasks in flight, ties broken by lowest index. Tasks sent to the same
/// lane keep arrival order; tasks on different lanes complete in any
/// order.
///
/// [run] keeps the transfer-cost threshold, and on the web everything
/// runs inline, matching the other runners. Call [close] when done, or
/// keep one pool for the app's lifetime.
final class PoolIsolateRunner implements IsolateRunner {
  /// Creates a pool of [size] lanes. Work whose payload is under
  /// [threshold] stays inline.
  ///
  /// The default of four lanes suits latency-hiding on slow filesystems;
  /// past the point where the medium saturates, more lanes only add
  /// isolate memory.
  PoolIsolateRunner({
    this.size = 4,
    this.threshold = ComputeIsolateRunner.defaultThreshold,
  })  : assert(size > 0, 'size must be at least 1'),
        _workers = List.generate(
          size,
          (_) => WorkerIsolateRunner(threshold: threshold),
        ),
        _inFlight = List.filled(size, 0);

  /// How many worker lanes the pool holds.
  final int size;

  /// Below this many bytes, [run] executes inline.
  final int threshold;

  final List<WorkerIsolateRunner> _workers;
  final List<int> _inFlight;
  bool _closed = false;

  @override
  Future<R> run<M, R>(
    FutureOr<R> Function(M message) task,
    M message, {
    int cost = 0,
  }) async {
    if (kIsWeb || cost < threshold) return await task(message);
    return await _dispatch((worker) => worker.run(task, message, cost: cost));
  }

  @override
  Future<R> runHeavy<R>(FutureOr<R> Function() task) async =>
      await (kIsWeb ? task() : _dispatch((worker) => worker.runHeavy(task)));

  /// Closes every lane. Pending tasks fail with [StateError]; further
  /// calls throw one immediately.
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    await Future.wait([for (final worker in _workers) worker.close()]);
  }

  Future<R> _dispatch<R>(
    Future<R> Function(WorkerIsolateRunner worker) send,
  ) async {
    if (_closed) throw StateError('PoolIsolateRunner is closed');
    var lane = 0;
    for (var i = 1; i < _workers.length; i++) {
      if (_inFlight[i] < _inFlight[lane]) lane = i;
    }
    _inFlight[lane]++;
    try {
      return await send(_workers[lane]);
    } finally {
      _inFlight[lane]--;
    }
  }
}
