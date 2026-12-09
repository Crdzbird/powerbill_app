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

  PriceSourceEntity source(String code, int fetchedAtMillis) =>
      PriceSourceEntity(
        code: code,
        name: code,
        kind: 'regulated',
        unit: 'EUR/kWh',
        isDefault: false,
        isSelectable: true,
        kindLabel: 'Regulada',
        labelLanguage: 'es',
        fetchedAtMillis: fetchedAtMillis,
      );

  test('a stub made for a cached price is not a catalogue', () async {
    await dao.ensureSource('ree_pvpc');

    expect(await dao.getFetchedSources(), isEmpty);
  });

  test('only the newest fetch is the catalogue', () async {
    await dao.upsertSources([source('ree_pvpc', 10), source('gone', 10)]);
    await dao.upsertSources([source('ree_pvpc', 20), source('omie_spot', 20)]);

    final codes = (await dao.getFetchedSources()).map((s) => s.code);

    expect(codes, unorderedEquals(['ree_pvpc', 'omie_spot']));
  });
}
