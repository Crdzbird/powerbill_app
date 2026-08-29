@TestOn('vm')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:local_isolate/local_isolate.dart';

/// Top-level, so it can cross an isolate boundary.
int double_(int value) => value * 2;

int throwing(int value) => throw StateError('boom');

/// Thunk factories, top-level so the closures they build capture only
/// their own arguments — a closure written inline in a test body drags
/// the test's scope along, and that scope contains the (unsendable)
/// runner.
int Function() doubling(int value) => () => value * 2;

int Function() squaring(int value) => () => value * value;

int Function() summing(List<int> values) =>
    () => values.fold(0, (a, b) => a + b);

void main() {
  group('the worker runner', () {
    late WorkerIsolateRunner runner;

    setUp(() => runner = WorkerIsolateRunner());
    tearDown(() => runner.close());

    test('runs the task and returns its result', () async {
      expect(await runner.run(double_, 21, cost: 1 << 20), 42);
    });

    test('stays inline below the threshold', () async {
      expect(await runner.run(double_, 21), 42);
    });

    test('reuses one isolate across many calls', () async {
      // The point of persistence: ten thousand hops would be minutes of
      // spawn cost; through one worker they are quick. The contract that
      // matters is that every result is right and arrives promptly.
      final watch = Stopwatch()..start();
      for (var i = 0; i < 1000; i++) {
        expect(await runner.runHeavy(doubling(i)), i * 2);
      }
      watch.stop();
      expect(watch.elapsed.inSeconds, lessThan(5));
    });

    test('closures capture state into the worker, results come back',
        () async {
      final input = [1, 2, 3];
      expect(await runner.runHeavy(summing(input)), 6);
      // The worker got a copy; the caller's list is untouched.
      expect(input, [1, 2, 3]);
    });

    test('concurrent callers each get their own answer', () async {
      final results = await Future.wait([
        for (var i = 0; i < 20; i++) runner.runHeavy(squaring(i)),
      ]);
      expect(results, [for (var i = 0; i < 20; i++) i * i]);
    });

    test('lets an error surface as itself, and stays healthy after',
        () async {
      await expectLater(
        () => runner.run(throwing, 1, cost: 1 << 20),
        throwsA(
          isA<StateError>().having((e) => e.message, 'message', 'boom'),
        ),
      );
      expect(await runner.runHeavy(() => 7), 7);
    });

    test('close fails what is pending and rejects what comes after',
        () async {
      // Attach the handler eagerly: the failure lands during close(),
      // before a later await would subscribe.
      final inFlight = runner.runHeavy(doubling(1)).then<Object?>(
            (value) => value,
            onError: (Object error) => error,
          );
      await runner.close();
      expect(await inFlight, anyOf(2, isA<StateError>()));
      await expectLater(
        () => runner.runHeavy(doubling(2)),
        throwsStateError,
      );
    });

    test('an over-capturing closure fails with an explanation, not a '
        'serialisation dump', () async {
      // This closure is built right here, so its context chain includes
      // this test's scope — which holds the runner. That must fail, and
      // fail helpfully.
      await expectLater(
        () => runner.runHeavy(() => runner.threshold),
        throwsA(
          isA<ArgumentError>().having(
            (e) => '${e.message}',
            'message',
            contains('top-level helper'),
          ),
        ),
      );
      // And the runner is still healthy.
      expect(await runner.runHeavy(doubling(3)), 6);
    });

    test('close is idempotent', () async {
      await runner.close();
      await runner.close();
    });
  });
}
