import 'dart:async';
import 'dart:isolate';

import 'package:flutter/foundation.dart';
import 'package:local_isolate/src/isolate_runner.dart';

/// The production [IsolateRunner].
///
/// ## Why there is a threshold at all
///
/// An isolate hop is not free and it is not only the spawn: the result has to
/// be copied back, and that copy happens on the main isolate. For a small
/// payload the copy costs more than the work it saved.
///
/// Measured against this app's own parse path — a `{data, meta}` envelope of
/// price rows turned into models — on a desktop VM, taking the longest the
/// event loop went unserved as a stand-in for a dropped frame:
///
/// | rows | payload | inline blocks | off-thread blocks |
/// |-----:|--------:|--------------:|------------------:|
/// |   24 |    5 KB |        <1 ms  |            2.6 ms |
/// |  720 |  161 KB |        3.1 ms |            2.6 ms |
/// | 2880 |  646 KB |        7.2 ms |            2.6 ms |
///
/// The off-thread column is flat because it is transfer cost, which does not
/// grow the way parsing does. So the hop is a loss on a single day, a wash on
/// a month of hourly prices, and a clear win on a month of quarter-hourly
/// ones — which is exactly what [defaultThreshold] is set to catch.
///
/// Total latency is slightly *worse* off-thread in every row of that table.
/// That is the wrong thing to optimise: what drops frames is the main thread
/// being unavailable, not the work taking longer in the background.
final class ComputeIsolateRunner implements IsolateRunner {
  /// Creates a runner. Work whose payload is under [threshold] stays inline.
  const ComputeIsolateRunner({this.threshold = defaultThreshold});

  /// Payload size, in bytes, at which handing work over starts paying for
  /// itself. Matches the threshold Dio applies to its own JSON decoding, so
  /// a response does not get isolated for decoding and then not for mapping.
  static const int defaultThreshold = 50 * 1024;

  /// Below this many bytes, [run] executes inline.
  final int threshold;

  @override
  Future<R> run<M, R>(
    FutureOr<R> Function(M message) task,
    M message, {
    int cost = 0,
  }) async {
    if (cost < threshold) return await task(message);
    return await compute(task, message);
  }

  @override
  Future<R> runHeavy<R>(FutureOr<R> Function() task) async =>
      await (kIsWeb ? task() : Isolate.run(task));
}
