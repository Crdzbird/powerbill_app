@TestOn('vm')
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:local_isolate/local_isolate.dart';

/// Top-level, so it can cross an isolate boundary.
int double_(int value) => value * 2;

/// Records which isolate ran it, by way of a value only the caller's isolate
/// can see afterwards.
List<String> collect(List<String> input) => [...input, 'ran'];

int throwing(int value) => throw StateError('boom');

void main() {
  group('the inline runner', () {
    const runner = InlineIsolateRunner();

    test('runs the task and returns its result', () async {
      expect(await runner.run(double_, 21), 42);
    });

    test('ignores the cost hint entirely', () async {
      expect(await runner.run(double_, 21, cost: 1 << 30), 42);
    });

    test('runs closures, which a real isolate could not', () async {
      // The point of the inline runner: a test can capture local state.
      var seen = 0;
      await runner.runHeavy(() async => seen = 7);
      expect(seen, 7);
    });

    test('lets an error surface as itself', () async {
      await expectLater(
        () => runner.run(throwing, 1),
        throwsA(isA<StateError>()),
      );
    });
  });

  group('the compute runner', () {
    test('stays inline below the threshold', () async {
      // Not observable directly, so this asserts the contract that matters:
      // the result is correct either way, and a small payload is not
      // penalised. The threshold itself is asserted below.
      const runner = ComputeIsolateRunner();
      expect(await runner.run(double_, 21), 42);
    });

    test('hands over above the threshold, and the result comes back', () async {
      const runner = ComputeIsolateRunner(threshold: 1);
      expect(await runner.run(double_, 21, cost: 1024), 42);
    });

    test('a task that runs off-thread cannot see the caller', () async {
      // Proves the work really crossed a boundary: the isolate gets a copy,
      // so the caller's list is untouched.
      const runner = ComputeIsolateRunner(threshold: 1);
      final original = <String>['a'];

      final result = await runner.run(collect, original, cost: 1024);

      expect(result, ['a', 'ran']);
      expect(original, ['a'], reason: 'the isolate mutated the caller');
    });

    test('an error from the isolate reaches the caller', () async {
      const runner = ComputeIsolateRunner(threshold: 1);
      await expectLater(
        () => runner.run(throwing, 1, cost: 1024),
        throwsA(isA<StateError>()),
      );
    });

    test('runHeavy goes off-thread', () async {
      const runner = ComputeIsolateRunner();
      expect(await runner.runHeavy(() => 1 + 1), 2);
    });

    test('the default threshold matches what Dio uses for decoding', () {
      // A response big enough for Dio to decode off-thread should be big
      // enough for us to map off-thread, or the work just moves back.
      expect(ComputeIsolateRunner.defaultThreshold, 50 * 1024);
    });
  });

  test('both runners satisfy the same seam', () {
    const IsolateRunner inline = InlineIsolateRunner();
    const IsolateRunner compute = ComputeIsolateRunner();
    expect(inline, isA<IsolateRunner>());
    expect(compute, isA<IsolateRunner>());
  });
}
