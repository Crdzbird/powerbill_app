@TestOn('vm')
library;

import 'package:decimal/decimal.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

void main() {
  late PowerbillDatabase database;
  late PowerbillDao dao;

  setUp(() {
    database = PowerbillDatabase.forTesting(NativeDatabase.memory());
    dao = database.powerbillDao;
  });

  tearDown(() => database.close());

  PowerbillEntity bill({
    required int id,
    required String amount,
    required DateTime startsAt,
    String amountLabel = '',
    String amountWithTax = '',
    String amountWithTaxLabel = '',
    String sourceCode = 'ree_pvpc',
    String localDate = '2026-08-02',
    Duration span = const Duration(hours: 1),
    String localStart = '00:00',
    String localEnd = '01:00',
    String hourLabel = '00-01h',
    bool cheapest = false,
  }) => PowerbillEntity(
    id: id,
    sourceCode: sourceCode,
    startsAt: startsAt,
    endsAt: startsAt.add(span),
    amount: amount,
    amountLabel: amountLabel,
    amountWithTax: amountWithTax,
    amountWithTaxLabel: amountWithTaxLabel,
    localDate: localDate,
    localStartTime: localStart,
    localEndTime: localEnd,
    hourLabel: hourLabel,
    periodLabel: '',
    labelLanguage: '',
    cheapest: cheapest,
  );

  group('schema round-trip', () {
    test('every column survives storage', () async {
      final original = bill(
        id: 1,
        amount: '0.20669',
        amountLabel: '0,20669 €/kWh',
        amountWithTax: '0.25009',
        amountWithTaxLabel: '0,25009 €/kWh',
        startsAt: DateTime.utc(2026, 8, 2, 10),
        localStart: '12:00',
        localEnd: '13:00',
        hourLabel: '12-13h',
        cheapest: true,
      );

      await dao.insertPowerbill(original);

      expect(await dao.getPowerbillById(1), original);
    });

    test('amount is stored as exact TEXT, not a REAL', () async {
      await dao.insertPowerbill(
        bill(id: 1, amount: '0.20669', startsAt: DateTime.utc(2026, 8, 2)),
      );

      final stored = await dao.getPowerbillById(1);

      expect(stored!.amount, '0.20669');
      expect(stored.value, Decimal.parse('0.20669'));
    });

    test('a negative price round-trips with its sign', () async {
      await dao.insertPowerbill(
        bill(id: 1, amount: '-0.0003', startsAt: DateTime.utc(2026, 8, 2)),
      );

      final stored = await dao.getPowerbillById(1);

      expect(stored!.amount, '-0.0003');
      expect(stored.isNegative, isTrue);
    });

    test('timestamps come back in UTC, not the device zone', () async {
      final startsAt = DateTime.utc(2026, 8, 2, 10);
      await dao.insertPowerbill(bill(id: 1, amount: '0.1', startsAt: startsAt));

      final stored = await dao.getPowerbillById(1);

      // DateTime.== compares isUtc as well as the instant, so a local-decoded
      // row would compare unequal to the identical row off the wire and every
      // cache read would look like a state change.
      expect(stored!.startsAt.isUtc, isTrue);
      expect(stored.startsAt, startsAt);
    });

    test('millisecond precision is preserved', () async {
      final startsAt = DateTime.utc(2026, 8, 2, 10, 0, 0, 123);
      await dao.insertPowerbill(bill(id: 1, amount: '0.1', startsAt: startsAt));

      expect((await dao.getPowerbillById(1))!.startsAt, startsAt);
    });
  });

  group('foreign key to price_sources', () {
    test('is enforced — an unknown source is rejected', () async {
      // Bypasses insertPowerbills, which would create the parent first.
      await expectLater(
        database
            .into(database.powerbills)
            .insert(
              bill(
                id: 1,
                amount: '0.1',
                startsAt: DateTime.utc(2026, 8, 2),
                sourceCode: 'never_seen',
              ),
            ),
        throwsA(isA<Exception>()),
      );
    });

    test('inserting prices creates the parent source row', () async {
      await dao.insertPowerbills([
        bill(
          id: 1,
          amount: '0.1',
          startsAt: DateTime.utc(2026, 8, 2),
          sourceCode: 'omie_spot',
        ),
      ]);

      final source = await dao.getSourceByCode('omie_spot');
      expect(source, isNotNull);
      expect(source!.code, 'omie_spot');
      // A stub the real catalogue fills in later.
      expect(source.unit, 'EUR/kWh');
    });

    test(
      'the real catalogue fills the stub in without losing prices',
      () async {
        await dao.insertPowerbills([
          bill(id: 1, amount: '0.1', startsAt: DateTime.utc(2026, 8, 2)),
        ]);

        await dao.upsertSources([
          const PriceSourceEntity(
            code: 'ree_pvpc',
            name: 'PVPC (Red Electrica REData)',
            kind: 'regulated',
            unit: 'EUR/kWh',
            isDefault: true,
            isSelectable: true,
          ),
        ]);

        expect(
          (await dao.getSourceByCode('ree_pvpc'))!.name,
          'PVPC (Red Electrica REData)',
        );
        expect(await dao.countForDate('2026-08-02'), 1);
      },
    );

    test('deleting a source cascades to its prices', () async {
      await dao.insertPowerbills([
        bill(id: 1, amount: '0.1', startsAt: DateTime.utc(2026, 8, 2)),
        bill(
          id: 2,
          amount: '0.2',
          startsAt: DateTime.utc(2026, 8, 2, 1),
          sourceCode: 'omie_spot',
        ),
      ]);

      await (database.delete(
        database.priceSources,
      )..where((s) => s.code.equals('ree_pvpc'))).go();

      final remaining = await dao.getAllPowerbills();
      expect(remaining.map((p) => p.id), [2]);
    });
  });

  group('joins', () {
    setUp(() async {
      await dao.upsertSources([
        const PriceSourceEntity(
          code: 'ree_pvpc',
          name: 'PVPC (Red Electrica REData)',
          kind: 'regulated',
          unit: 'EUR/kWh',
          isDefault: true,
          isSelectable: true,
        ),
        const PriceSourceEntity(
          code: 'tarifaluzhora_pvpc',
          name: 'PVPC (tarifaluzhora.es, scraped)',
          kind: 'regulated',
          unit: 'EUR/kWh',
          isDefault: false,
          isSelectable: false,
        ),
      ]);
    });

    test(
      'getPowerbillsWithSource carries the unit from the parent row',
      () async {
        await dao.insertPowerbills([
          bill(id: 1, amount: '0.1', startsAt: DateTime.utc(2026, 8, 2)),
        ]);

        final rows = await dao.getPowerbillsWithSource('2026-08-02');

        expect(rows, hasLength(1));
        // The unit lives on the source, which is the whole point of the FK.
        expect(rows.single.unit, 'EUR/kWh');
        expect(rows.single.sourceName, 'PVPC (Red Electrica REData)');
        expect(rows.single.powerbill.amount, '0.1');
      },
    );

    test('the scraped cross-check feed is stored but not selectable', () async {
      final selectable = await dao.getSelectableSources();

      expect(selectable.map((s) => s.code), ['ree_pvpc']);
      expect(await dao.getSources(), hasLength(2));
      expect((await dao.getDefaultSource())!.code, 'ree_pvpc');
    });

    test('filtering by source returns only that series', () async {
      await dao.insertPowerbills([
        bill(id: 1, amount: '0.1', startsAt: DateTime.utc(2026, 8, 2)),
        bill(
          id: 2,
          amount: '0.2',
          startsAt: DateTime.utc(2026, 8, 2),
          sourceCode: 'tarifaluzhora_pvpc',
        ),
      ]);

      final pvpc = await dao.getPowerbillByDate(
        '2026-08-02',
        sourceCode: 'ree_pvpc',
      );

      expect(pvpc.map((p) => p.id), [1]);
      expect(await dao.countForDate('2026-08-02'), 2);
      expect(
        await dao.countForDate('2026-08-02', sourceCode: 'ree_pvpc'),
        1,
      );
    });
  });

  group('day and interval lookups', () {
    test('day lookup is keyed on the localDate string', () async {
      await dao.insertPowerbills([
        bill(id: 1, amount: '0.1', startsAt: DateTime.utc(2026, 8, 1, 22)),
        bill(id: 2, amount: '0.2', startsAt: DateTime.utc(2026, 8, 1, 23)),
        bill(
          id: 3,
          amount: '0.3',
          localDate: '2026-08-03',
          startsAt: DateTime.utc(2026, 8, 2, 22),
        ),
      ]);

      expect(
        (await dao.getPowerbillByDate('2026-08-02')).map((b) => b.id),
        [1, 2],
      );
      expect(await dao.countForDate('2026-08-02'), 2);
      expect(await dao.recordsExist('2026-08-02'), isTrue);
      expect(await dao.recordsExist('2026-01-01'), isFalse);
    });

    test('getPowerbillAt is half-open', () async {
      await dao.insertPowerbills([
        bill(
          id: 1,
          amount: '0.1',
          startsAt: DateTime.utc(2026, 8, 2, 10),
          span: const Duration(minutes: 15),
        ),
        bill(
          id: 2,
          amount: '0.2',
          startsAt: DateTime.utc(2026, 8, 2, 10, 15),
          span: const Duration(minutes: 15),
        ),
      ]);

      Future<int?> at(DateTime t) async => (await dao.getPowerbillAt(t))?.id;

      expect(await at(DateTime.utc(2026, 8, 2, 10)), 1);
      expect(await at(DateTime.utc(2026, 8, 2, 10, 14)), 1);
      // Exclusive upper bound: the boundary belongs to the next interval only.
      expect(await at(DateTime.utc(2026, 8, 2, 10, 15)), 2);
      expect(await at(DateTime.utc(2026, 8, 2, 12)), isNull);
    });

    test('getPowerbillAt works from a non-UTC local instant', () async {
      await dao.insertPowerbills([
        bill(id: 1, amount: '0.1', startsAt: DateTime.utc(2026, 8, 2, 10)),
      ]);

      final localised = DateTime.utc(2026, 8, 2, 10, 30).toLocal();
      expect((await dao.getPowerbillAt(localised))!.id, 1);
    });

    test('stores a 96-row 15-minute day intact', () async {
      await dao.insertPowerbills([
        for (var i = 0; i < 96; i++)
          bill(
            id: i,
            amount: i.isEven ? '0.05' : '-0.0003',
            sourceCode: 'omie_spot',
            startsAt: DateTime.utc(
              2026,
              8,
              1,
              22,
            ).add(Duration(minutes: 15 * i)),
            span: const Duration(minutes: 15),
            hourLabel: '00:00-00:15',
          ),
      ]);

      final day = await dao.getPowerbillByDate('2026-08-02');

      expect(day, hasLength(96));
      expect(day[1].isNegative, isTrue);
      expect(day.first.startsAt.isBefore(day.last.startsAt), isTrue);
    });

    test('stores a 23-hour DST day without complaint', () async {
      await dao.insertPowerbills([
        for (var i = 0; i < 23; i++)
          bill(
            id: i,
            amount: '0.1',
            localDate: '2026-03-29',
            startsAt: DateTime.utc(2026, 3, 28, 23).add(Duration(hours: i)),
          ),
      ]);

      expect(await dao.countForDate('2026-03-29'), 23);
    });

    test('getUniqueDates returns plain date strings, oldest first', () async {
      await dao.insertPowerbills([
        bill(
          id: 1,
          amount: '0.1',
          localDate: '2026-08-03',
          startsAt: DateTime.utc(2026, 8, 2, 22),
        ),
        bill(id: 2, amount: '0.1', startsAt: DateTime.utc(2026, 8, 1, 22)),
        bill(id: 3, amount: '0.1', startsAt: DateTime.utc(2026, 8, 1, 23)),
      ]);

      expect(await dao.getUniqueDates(), ['2026-08-02', '2026-08-03']);
    });

    test('cheapest lookups work per day and overall', () async {
      await dao.insertPowerbills([
        bill(id: 1, amount: '0.3', startsAt: DateTime.utc(2026, 8, 1, 22)),
        bill(
          id: 2,
          amount: '-0.0003',
          startsAt: DateTime.utc(2026, 8, 1, 23),
          cheapest: true,
        ),
        bill(
          id: 3,
          amount: '0.05',
          localDate: '2026-08-03',
          startsAt: DateTime.utc(2026, 8, 2, 22),
          cheapest: true,
        ),
      ]);

      expect((await dao.getCheapestPowerbillToday())!.id, 3);
      expect((await dao.getCheapestPowerbillByDate('2026-08-02'))!.id, 2);
      expect(await dao.getAllCheapestPowerbills(), hasLength(2));
    });

    test(
      'inserting the same id twice replaces rather than duplicates',
      () async {
        await dao.insertPowerbill(
          bill(id: 1, amount: '0.1', startsAt: DateTime.utc(2026, 8, 2)),
        );
        await dao.insertPowerbill(
          bill(id: 1, amount: '0.9', startsAt: DateTime.utc(2026, 8, 2)),
        );

        expect((await dao.getPowerbillById(1))!.amount, '0.9');
        expect(await dao.getAllPowerbills(), hasLength(1));
      },
    );
  });

  group('daily stats', () {
    test('null min/max/average are stored as NULL, not zero', () async {
      await dao.upsertStats(
        const PriceStatsEntity(
          sourceCode: 'omie_spot',
          localDate: '2026-08-02',
          intervalCount: 0,
          fetchedAtMillis: 0,
        ),
      );

      final stats = await dao.getStats('omie_spot', '2026-08-02');

      expect(stats, isNotNull);
      expect(stats!.minAmount, isNull);
      expect(stats.min, isNull);
      expect(stats.average, isNull);
      // Null means "nothing published" — never 0.
      expect(stats.hasData, isFalse);
      expect(stats.spread, isNull);
    });

    test('a populated day keeps exact decimals', () async {
      await dao.upsertStats(
        const PriceStatsEntity(
          sourceCode: 'ree_pvpc',
          localDate: '2026-08-02',
          intervalCount: 24,
          minAmount: '0.009',
          maxAmount: '0.25224',
          averageAmount: '0.13208',
          fetchedAtMillis: 0,
        ),
      );

      final stats = await dao.getStats('ree_pvpc', '2026-08-02');

      expect(stats!.min, Decimal.parse('0.009'));
      expect(stats.max, Decimal.parse('0.25224'));
      expect(stats.average, Decimal.parse('0.13208'));
      expect(stats.hasData, isTrue);
      expect(stats.spread, Decimal.parse('0.24324'));
    });

    test('a genuine zero average is distinguishable from no data', () async {
      await dao.upsertStats(
        const PriceStatsEntity(
          sourceCode: 'ree_pvpc',
          localDate: '2026-08-02',
          intervalCount: 24,
          averageAmount: '0',
          fetchedAtMillis: 0,
        ),
      );

      final stats = await dao.getStats('ree_pvpc', '2026-08-02');

      expect(stats!.average, Decimal.zero);
      expect(stats.hasData, isTrue);
    });

    test('the composite key means one row per source per day', () async {
      for (final amount in ['0.1', '0.2']) {
        await dao.upsertStats(
          PriceStatsEntity(
            sourceCode: 'ree_pvpc',
            localDate: '2026-08-02',
            intervalCount: 24,
            averageAmount: amount,
            fetchedAtMillis: 0,
          ),
        );
      }

      expect(
        (await dao.getStats('ree_pvpc', '2026-08-02'))!.averageAmount,
        '0.2',
      );
      expect(await dao.getStatsForDate('2026-08-02'), hasLength(1));
    });

    test('getStatsForDate joins every source side by side', () async {
      await dao.upsertSources([
        const PriceSourceEntity(
          code: 'ree_pvpc',
          name: 'PVPC',
          kind: 'regulated',
          unit: 'EUR/kWh',
          isDefault: true,
          isSelectable: true,
        ),
        const PriceSourceEntity(
          code: 'omie_spot',
          name: 'Spot',
          kind: 'wholesale',
          unit: 'EUR/kWh',
          isDefault: false,
          isSelectable: true,
        ),
      ]);
      await dao.upsertStats(
        const PriceStatsEntity(
          sourceCode: 'ree_pvpc',
          localDate: '2026-08-02',
          intervalCount: 24,
          averageAmount: '0.13208',
          fetchedAtMillis: 0,
        ),
      );
      await dao.upsertStats(
        const PriceStatsEntity(
          sourceCode: 'omie_spot',
          localDate: '2026-08-02',
          intervalCount: 96,
          minAmount: '-0.0003',
          fetchedAtMillis: 0,
        ),
      );

      final rows = await dao.getStatsForDate('2026-08-02');

      expect(rows, hasLength(2));
      final spot = rows.firstWhere((r) => r.stats.sourceCode == 'omie_spot');
      expect(spot.source!.kind, 'wholesale');
      expect(spot.stats.intervalCount, 96);
      expect(spot.stats.min, Decimal.parse('-0.0003'));
    });
  });

  group('subscriptions', () {
    test('setSubscription stores the complete topic set', () async {
      await dao.setSubscription('device-a', {'lowest_fare', 'above_avg'});

      expect(
        await dao.getSubscriptionTopics('device-a'),
        {'lowest_fare', 'above_avg'},
      );
    });

    test('is a full replace, so omitted topics are removed', () async {
      await dao.setSubscription('device-a', {'lowest_fare', 'above_avg'});
      await dao.setSubscription('device-a', {'lowest_fare'});

      // Mirrors the API contract: topics is the desired state, not a delta.
      expect(await dao.getSubscriptionTopics('device-a'), {'lowest_fare'});
    });

    test('is idempotent — running it twice changes nothing', () async {
      await dao.setSubscription('device-a', {'above_avg'});
      await dao.setSubscription('device-a', {'above_avg'});

      expect(await dao.getSubscriptionTopics('device-a'), {'above_avg'});
    });

    test('devices are independent', () async {
      await dao.setSubscription('device-a', {'lowest_fare'});
      await dao.setSubscription('device-b', {'above_avg'});

      expect(await dao.getSubscriptionTopics('device-a'), {'lowest_fare'});
      expect(await dao.getSubscriptionTopics('device-b'), {'above_avg'});
    });

    test('clearing cascades the topic rows away', () async {
      await dao.setSubscription('device-a', {'lowest_fare', 'above_avg'});
      await dao.setSubscription('device-b', {'above_avg'});

      await dao.clearSubscription('device-a');

      expect(await dao.getSubscriptionTopics('device-a'), isEmpty);
      // ON DELETE CASCADE must not reach past the device it was asked about.
      expect(await dao.getSubscriptionTopics('device-b'), {'above_avg'});
    });

    test('an unknown topic string round-trips instead of corrupting', () async {
      await dao.setSubscription('device-a', {'a_topic_from_a_newer_backend'});

      expect(
        await dao.getSubscriptionTopics('device-a'),
        {'a_topic_from_a_newer_backend'},
      );
    });
  });
}
