import 'dart:async';

import 'package:app/models/single_route.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(SingleRoute.reset);
  tearDown(SingleRoute.reset);

  test('opens the route the first time', () async {
    var opened = 0;
    final result = await SingleRoute.guard('a', () async {
      opened++;
      return 'value';
    });

    expect(opened, 1);
    expect(result, 'value');
  });

  test('a second call while the first is up does not open another', () async {
    var opened = 0;
    final first = Completer<Object?>();
    Future<Object?> open() {
      opened++;
      return first.future;
    }

    final a = SingleRoute.guard('a', open);
    final b = SingleRoute.guard('a', open);

    expect(opened, 1, reason: 'the double tap must not stack a second route');

    // Both callers get the same answer — the old code handed the second one a
    // completer nobody ever completed, so this future would have hung.
    first.complete('picked');
    expect(await a, 'picked');
    expect(await b, 'picked');
  });

  test('different keys do not block each other', () async {
    var opened = 0;
    Future<Object?> open() async {
      opened++;
      return null;
    }

    await SingleRoute.guard('a', open);
    await SingleRoute.guard('b', open);

    expect(opened, 2);
  });

  test('the key is released so it can be opened again', () async {
    var opened = 0;
    Future<Object?> open() async {
      opened++;
      return null;
    }

    await SingleRoute.guard('a', open);
    expect(SingleRoute.isOpen('a'), isFalse);

    await SingleRoute.guard('a', open);
    expect(opened, 2, reason: 'a dismissed sheet must be reopenable');
  });

  test('a route that throws still releases its key', () async {
    await expectLater(
      SingleRoute.guard('a', () => Future<Object?>.error(StateError('boom'))),
      throwsStateError,
    );

    // whenComplete runs on the error path too. Releasing only on success would
    // wedge the key shut for the rest of the session.
    expect(SingleRoute.isOpen('a'), isFalse);
  });

  test('holds the key while the route is up', () async {
    final route = Completer<Object?>();
    final guarded = SingleRoute.guard('a', () => route.future);

    expect(SingleRoute.isOpen('a'), isTrue);

    route.complete(null);
    await guarded;
    expect(SingleRoute.isOpen('a'), isFalse);
  });
}
