@TestOn('vm')
library;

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

  PowerbillEntity bill(String localDate, String sourceCode) => PowerbillEntity(
    id: Object.hash(localDate, sourceCode),
    sourceCode: sourceCode,
    startsAt: DateTime.utc(2026, 8, 2),
    endsAt: DateTime.utc(2026, 8, 2, 1),
    amount: '0.1',
    amountLabel: '',
    amountWithTax: '',
    amountWithTaxLabel: '',
    localDate: localDate,
    localStartTime: '00:00',
    localEndTime: '01:00',
    hourLabel: '',
    periodLabel: '',
    labelLanguage: '',
    cheapest: false,
  );

  test('finds a day inside the span, bounds included', () async {
    await dao.insertPowerbills([bill('2026-08-31', 'ree_pvpc')]);

    expect(await dao.hasPowerbillsBetween('2026-08-01', '2026-08-31'), isTrue);
    expect(await dao.hasPowerbillsBetween('2026-09-01', '2026-09-30'), isFalse);
  });

  test('another series does not count', () async {
    await dao.insertPowerbills([bill('2026-08-02', 'omie_spot')]);

    expect(
      await dao.hasPowerbillsBetween(
        '2026-08-01',
        '2026-08-31',
        sourceCode: 'ree_pvpc',
      ),
      isFalse,
    );
  });
}
