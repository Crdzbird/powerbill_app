import 'package:dart_envs/dart_envs.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:local_powerbill/src/database/converters/utc_date_time_converter.dart';
import 'package:local_powerbill/src/database/tables/daily_price_stats_table.dart';
import 'package:local_powerbill/src/database/tables/powerbills_table.dart';
import 'package:local_powerbill/src/database/tables/price_sources_table.dart';
import 'package:local_powerbill/src/datasource/powerbill/powerbill_dao.dart';

part 'powerbill_database.g.dart';

/// The local cache.
///
/// Replaces the previous Floor database. floor_generator cannot resolve on
/// Dart 3.12 — it pins `analyzer ^6.9.0`, whose `macros` dependency needs the
/// `_macros` SDK package Dart removed when macros were cancelled — which had
/// left the generated code being maintained by hand. Drift generates for real
/// (`analyzer ^13`) and models the API's foreign keys properly.
///
/// ## This is a new database file
///
/// Drift stores `<name>.sqlite` in the application documents directory, while
/// the old Floor/sqflite database lived in the platform databases directory.
/// They are different files, so this opens empty on an upgrading install and
/// no cross-ORM migration is attempted. That is deliberate: every column
/// changed meaning, the v1 rows were written under the old two-hour offset
/// bug, and this table is a cache the next fetch refills. The abandoned
/// sqflite file is a few KB and is reclaimed on uninstall.
@DriftDatabase(
  tables: [
    PriceSources,
    Powerbills,
    DailyPriceStats,
  ],
  daos: [PowerbillDao],
)
class PowerbillDatabase extends _$PowerbillDatabase {
  /// Opens the on-device database.
  ///
  /// The name is environment-specific so development, staging and production
  /// builds never share a cache.
  PowerbillDatabase() : super(driftDatabase(name: DartEnvs().databaseName));

  /// Opens against a caller-supplied executor. For tests.
  PowerbillDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // 2 added the server-rendered price label. Added rather than backfilled:
      // the text is language-dependent and this migration has no idea which
      // language the rows were fetched in, so existing rows keep an empty
      // label and fall back to client formatting until they are refetched.
      if (from < 2) await m.addColumn(powerbills, powerbills.amountLabel);
      // 3 added the server's taxed figure. Added rather than backfilled for
      // the same reason: the rate that produced it belongs to the day it was
      // fetched, and this migration cannot know what that was. Existing rows
      // keep an empty pair and fall back to client arithmetic until they are
      // refetched.
      if (from < 3) {
        await m.addColumn(powerbills, powerbills.amountWithTax);
        await m.addColumn(powerbills, powerbills.amountWithTaxLabel);
      }
      if (from < 4) {
        await m.addColumn(powerbills, powerbills.periodLabel);
        await m.addColumn(powerbills, powerbills.labelLanguage);
      }
      if (from < 5) {
        await customStatement('DROP TABLE IF EXISTS subscription_topics');
        await customStatement('DROP TABLE IF EXISTS subscriptions');
      }
      if (from < 6) {
        await m.addColumn(priceSources, priceSources.kindLabel);
        await m.addColumn(priceSources, priceSources.labelLanguage);
        await m.addColumn(priceSources, priceSources.fetchedAtMillis);
      }
    },
    beforeOpen: (details) async {
      // Off by default in SQLite, and the whole point of the schema. Without
      // it a powerbill could name a source that does not exist and the
      // cascades below would never fire.
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
