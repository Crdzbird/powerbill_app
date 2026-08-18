@TestOn('vm')
library;

import 'package:flutter_test/flutter_test.dart';

import '../helpers/repository_harness.dart';

/// Browsing back through History should not ask the server for months it
/// cannot serve.
///
/// The service keeps ten days. The device keeps everything it has ever seen.
/// So every step into a past month used to fetch the same ten days of today's
/// prices, discard them for being outside the range, and render the month from
/// the cache anyway, having made the user wait for it.
void main() {
  late RepositoryHarness harness;

  tearDown(() => harness.close());

  /// A harness whose cache holds [days], each with a single interval.
  Future<RepositoryHarness> seeded(List<String> days) async {
    final result = RepositoryHarness({
      // Present, and deliberately not what any of these tests want back. A
      // request reaching it is the failure being tested for.
      '/api/powerbills': (200, envelope(const <Map<String, Object?>>[])),
    });
    for (final day in days) {
      await result.seed(
        intervalsFrom(
          ['0.10'],
          from: DateTime.utc(2026, 8, 1, 10),
          localDate: day,
        ),
      );
    }
    return result;
  }

  test('a closed month is read locally and never asked for', () async {
    harness = await seeded(['2026-03-04', '2026-03-05']);

    final (error, rows) = await harness.repository.fetchRange(
      fromLocalDate: '2026-03-01',
      toLocalDate: '2026-03-31',
    );

    expect(error, isNull);
    expect(rows, hasLength(2));
    expect(
      harness.adapter.requested,
      isEmpty,
      reason: 'March cannot change, and the server has not held it for months',
    );
  });

  test('the month containing today is asked for, even holding today', () async {
    // This test used to assert the opposite, and that is how the bug shipped:
    // holding today was read as holding the month. A fresh install caches
    // today at launch and nothing else, so on the first History open the
    // month rendered as one day with the average, the cheapest and the
    // priciest all being it.
    //
    // `currentTariffDay` answers from the interval covering now, so seeding a
    // day that covers this instant is what makes today today.
    final now = DateTime.now().toUtc();
    final today = '${now.year}-${_two(now.month)}-${_two(now.day)}';
    final earlier = '${now.year}-${_two(now.month)}-01';
    harness = RepositoryHarness({
      '/api/powerbills': (200, envelope([_row(earlier, '0.30')])),
    });
    await harness.seed(
      intervalsFrom(
        ['0.10', '0.20'],
        from: DateTime.utc(now.year, now.month, now.day, now.hour),
        localDate: today,
      ),
    );

    final (error, rows) = await harness.repository.fetchRange(
      fromLocalDate: earlier,
      toLocalDate: '${now.year}-${_two(now.month)}-28',
    );

    expect(error, isNull);
    expect(harness.adapter.requested, isNotEmpty);
    expect(
      rows!.map((row) => row.localDate),
      contains(earlier),
      reason: 'the day only the server had has to reach the screen',
    );
  });

  test('an empty cache is asked for, whatever the dates say', () async {
    // A closed month nobody has ever loaded has to be asked for once, even
    // though the answer is likely to be nothing.
    harness = await seeded(['2026-03-04']);

    await harness.repository.fetchRange(
      fromLocalDate: '2026-01-01',
      toLocalDate: '2026-01-31',
    );

    expect(harness.adapter.requested, isNotEmpty);
  });

  test('a month that has not happened yet is always asked for', () async {
    // Tomorrow's prices publish during the evening, and the cache cannot know
    // whether that has happened.
    final next = DateTime.now().toUtc().add(const Duration(days: 40));
    harness = await seeded(['${next.year}-${_two(next.month)}-02']);

    await harness.repository.fetchRange(
      fromLocalDate: '${next.year}-${_two(next.month)}-01',
      toLocalDate: '${next.year}-${_two(next.month)}-28',
    );

    expect(harness.adapter.requested, isNotEmpty);
  });
}

String _two(int value) => value.toString().padLeft(2, '0');

/// One published hour, in the shape the API sends it.
Map<String, Object?> _row(String localDate, String amount) {
  final start = DateTime.utc(2026).toIso8601String();
  return {
    'id': 1,
    'starts_at': start,
    'ends_at': start,
    'amount': amount,
    'source': 'ree_pvpc',
    'local_date': localDate,
    'local_start_time': '10:00',
    'local_end_time': '11:00',
    'hour_label': '',
    'cheapest': false,
  };
}
