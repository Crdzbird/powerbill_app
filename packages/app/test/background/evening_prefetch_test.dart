@TestOn('vm')
library;

import 'package:app/background/evening_prefetch.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/repository_harness.dart';

/// A fixed local instant, so "is it after ten" never depends on when the suite
/// happens to run.
DateTime at(int hour) => DateTime(2026, 8, 2, hour, 30);

void main() {
  group('the window', () {
    test('opens at ten and stays open until midnight', () {
      expect(EveningPrefetch.isDue(at(21)), isFalse);
      expect(EveningPrefetch.isDue(at(22)), isTrue);
      expect(EveningPrefetch.isDue(at(23)), isTrue);
    });

    test('is shut in the small hours, when tomorrow is already today', () {
      expect(EveningPrefetch.isDue(at(0)), isFalse);
      expect(EveningPrefetch.isDue(at(9)), isFalse);
    });

    test('counts down to the next opening', () {
      expect(
        EveningPrefetch.untilWindow(DateTime(2026, 8, 2, 21, 30)),
        const Duration(minutes: 30),
      );
      // Zero rather than negative, so a caller can treat "open now" and "wait
      // this long" as one code path.
      expect(EveningPrefetch.untilWindow(at(23)), Duration.zero);
    });
  });

  group('the fetch', () {
    late RepositoryHarness harness;

    tearDown(() => harness.close());

    /// A harness whose cache already holds [today], so `currentTariffDay`
    /// answers from it rather than going to the network.
    Future<RepositoryHarness> seeded({
      String today = '2026-08-02',
      Map<String, (int, Object?)> responses = const {},
    }) async {
      final result = RepositoryHarness(responses);
      await result.seed(
        intervalsFrom(['0.10'], from: at(22), localDate: today),
      );
      return result;
    }

    test('asks for tomorrow once the window is open', () async {
      harness = await seeded(
        responses: {'/api/powerbills': (200, envelope(<dynamic>[]))},
      );

      await EveningPrefetch(harness.repository).run(now: at(22));

      expect(
        harness.adapter.requestedUris.any(
          (uri) => uri.query.contains('2026-08-03'),
        ),
        isTrue,
        reason:
            'the day after the cached tariff day should have been asked '
            'for',
      );
    });

    test('does nothing before the window', () async {
      harness = await seeded();

      final ran = await EveningPrefetch(harness.repository).run(now: at(21));

      expect(ran, isFalse);
      expect(harness.adapter.requested, isEmpty);
    });

    test('does not re-fetch a day already cached', () async {
      harness = await seeded();
      // Tomorrow is already in the cache, so the evening has nothing to do.
      await harness.seed(
        intervalsFrom(['0.10'], from: at(23), localDate: '2026-08-03'),
      );

      final ran = await EveningPrefetch(harness.repository).run(now: at(22));

      expect(ran, isFalse);
      expect(harness.adapter.requested, isEmpty);
    });

    test('rolls into the next month rather than inventing the 32nd', () async {
      harness = await seeded(
        today: '2026-08-31',
        responses: {'/api/powerbills': (200, envelope(<dynamic>[]))},
      );

      await EveningPrefetch(harness.repository).run(now: at(22));

      expect(
        harness.adapter.requestedUris.any(
          (uri) => uri.query.contains('2026-09-01'),
        ),
        isTrue,
      );
    });

    test('reports a server failure without throwing', () async {
      harness = await seeded(responses: {'/api/powerbills': (500, null)});

      // It runs unattended, so its failure mode has to be a quiet no rather
      // than an exception surfacing inside a timer callback.
      expect(
        await EveningPrefetch(harness.repository).run(now: at(22)),
        isFalse,
      );
    });
  });
}
