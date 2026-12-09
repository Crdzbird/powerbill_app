import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_powerbill/local_powerbill.dart';

/// `price_sources` as every version before 6 created it.
const _priceSourcesBefore6 =
    'CREATE TABLE price_sources (code TEXT NOT NULL PRIMARY KEY, '
    "name TEXT NOT NULL DEFAULT '', kind TEXT NOT NULL DEFAULT '', "
    "unit TEXT NOT NULL DEFAULT 'EUR/kWh', "
    'is_default INTEGER NOT NULL DEFAULT 0, '
    'is_selectable INTEGER NOT NULL DEFAULT 1)';

void main() {
  test('version 5 drops the push subscription mirror', () async {
    final database = PowerbillDatabase.forTesting(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute(_priceSourcesBefore6)
          ..execute(
            'CREATE TABLE subscriptions (device_token TEXT PRIMARY KEY, '
            'synced_at_millis INTEGER NOT NULL)',
          )
          ..execute(
            'CREATE TABLE subscription_topics (device_token TEXT NOT NULL '
            'REFERENCES subscriptions (device_token) ON DELETE CASCADE, '
            'topic TEXT NOT NULL, PRIMARY KEY (device_token, topic))',
          )
          ..execute("INSERT INTO subscriptions VALUES ('device-a', 0)")
          ..execute(
            "INSERT INTO subscription_topics VALUES ('device-a', 'lowest')",
          )
          ..execute('PRAGMA user_version = 4'),
      ),
    );
    addTearDown(database.close);

    final tables = await database
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'table'")
        .map((row) => row.read<String>('name'))
        .get();

    expect(tables, isNot(contains('subscriptions')));
    expect(tables, isNot(contains('subscription_topics')));
  });

  test('version 6 keeps the catalogue and its fetch time', () async {
    final database = PowerbillDatabase.forTesting(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute(_priceSourcesBefore6)
          ..execute("INSERT INTO price_sources (code) VALUES ('ree_pvpc')")
          ..execute('PRAGMA user_version = 5'),
      ),
    );
    addTearDown(database.close);

    final row = await database.powerbillDao.getSourceByCode('ree_pvpc');

    expect(row!.fetchedAtMillis, 0);
    expect(row.kindLabel, isEmpty);
    expect(row.labelLanguage, isEmpty);
  });
}
