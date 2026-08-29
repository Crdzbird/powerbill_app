@TestOn('vm')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:local_isolate/local_isolate.dart';

/// Top-level, so it can cross an isolate boundary.
int double_(int value) => value * 2;

/// Thunk factories, top-level so the closures they build capture only
/// their own arguments — never the (unsendable) pool in the test scope.
int Function() squaring(int value) => () => value * value;

int Function() throwing(String message) => () => throw StateError(message);

/// Each worker isolate gets its own copy of this global, so the value a
/// task returns counts how many tasks ran on THAT lane's isolate.
int _tasksOnThisIsolate = 0;

int Function() countingOnLane() => () => ++_tasksOnThisIsolate;

void main() {
  group('the pool runner', () {
    late PoolIsolateRunner pool;

    setUp(() => pool = PoolIsolateRunner(size: 2));
    tearDown(() => pool.close());

    test('runs the task and returns its result', () async {
      expect(await pool.run(double_, 21, cost: 1 << 20), 42);
    });

    test('stays inline below the threshold', () async {
      expect(await pool.run(double_, 21), 42);
    });

    test('concurrent callers each get their own answer', () async {
      final results = await Future.wait([
        for (var i = 0; i < 20; i++) pool.runHeavy(squaring(i)),
      ]);
      expect(results, [for (var i = 0; i < 20; i++) i * i]);
    });

    test('in-flight tasks spread across the lanes', () async {
      // Eight tasks dispatched before any completes: least-busy dispatch
      // alternates lanes, so each lane's isolate runs exactly four and
      // its per-isolate counter never exceeds four. A single lane would
      // have counted to eight.
      final results = await Future.wait([
        for (var i = 0; i < 8; i++) pool.runHeavy(countingOnLane()),
      ]);
      expect(results..sort(), [1, 1, 2, 2, 3, 3, 4, 4]);
    });

    test('sequential traffic stays on one lane', () async {
      // Awaited one at a time, in-flight is always zero at dispatch, so
      // the tie-break picks lane 0 every time and its counter climbs.
      for (var i = 1; i <= 4; i++) {
        expect(await pool.runHeavy(countingOnLane()), i);
      }
    });

    test('an error surfaces as itself and the pool stays healthy',
        () async {
      await expectLater(
        () => pool.runHeavy(throwing('boom')),
        throwsA(
          isA<StateError>().having((e) => e.message, 'message', 'boom'),
        ),
      );
      expect(await pool.runHeavy(squaring(3)), 9);
    });

    test('close fails what is pending and rejects what comes after',
        () async {
      // Attach the handler eagerly: the failure lands during close(),
      // before a later await would subscribe.
      final inFlight = pool.runHeavy(squaring(2)).then<Object?>(
            (value) => value,
            onError: (Object error) => error,
          );
      await pool.close();
      expect(await inFlight, anyOf(4, isA<StateError>()));
      await expectLater(
        () => pool.runHeavy(squaring(3)),
        throwsStateError,
      );
    });

    test('close is idempotent', () async {
      await pool.close();
      await pool.close();
    });
  });
}
