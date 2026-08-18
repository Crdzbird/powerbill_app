import 'package:drift/drift.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';
import 'package:local_powerbill/src/database/tables/daily_price_stats_table.dart';
import 'package:local_powerbill/src/database/tables/powerbills_table.dart';
import 'package:local_powerbill/src/database/tables/price_sources_table.dart';
import 'package:local_powerbill/src/database/tables/subscriptions_table.dart';

part 'powerbill_dao.g.dart';

/// One interval together with the series it belongs to.
///
/// The point of the foreign key: the display [unit] lives on the source, not
/// on the interval, so rendering a price correctly needs both rows. Fetching
/// them in one join beats a query per row.
class PowerbillWithSource {
  const PowerbillWithSource({required this.powerbill, required this.source});

  /// The priced interval.
  final PowerbillEntity powerbill;

  /// The series it came from, or null if the join found no parent.
  final PriceSourceEntity? source;

  /// The unit to render next to the price, e.g. `EUR/kWh`.
  String get unit => source?.unit ?? 'EUR/kWh';

  /// The human-readable series name, falling back to its code.
  String get sourceName =>
      source?.name.isNotEmpty ?? false ? source!.name : powerbill.sourceCode;
}

/// Cache access for prices, sources, aggregates and subscriptions.
///
/// Day lookups are keyed on `localDate` — a plain `yyyy-MM-dd` string — rather
/// than on an instant. Keying on a `DateTime` meant the row a device retrieved
/// for "today" depended on the device's own timezone.
@DriftAccessor(
  tables: [PriceSources, Powerbills, DailyPriceStats, Subscriptions,
      SubscriptionTopics],
)
class PowerbillDao extends DatabaseAccessor<PowerbillDatabase>
    with _$PowerbillDaoMixin {
  PowerbillDao(super.attachedDatabase);

  // ---------------------------------------------------------------- sources

  /// Replaces the cached series catalogue.
  Future<void> upsertSources(List<PriceSourceEntity> sources) async {
    await batch((b) => b.insertAllOnConflictUpdate(priceSources, sources));
  }

  /// Every cached series.
  Future<List<PriceSourceEntity>> getSources() => select(priceSources).get();

  /// The series the user may choose between.
  Future<List<PriceSourceEntity>> getSelectableSources() =>
      (select(priceSources)..where((s) => s.isSelectable.equals(true))).get();

  /// The default series, which is what omitting `?source=` returns.
  Future<PriceSourceEntity?> getDefaultSource() =>
      (select(priceSources)..where((s) => s.isDefault.equals(true)))
          .getSingleOrNull();

  Future<PriceSourceEntity?> getSourceByCode(String code) =>
      (select(priceSources)..where((s) => s.code.equals(code)))
          .getSingleOrNull();

  /// Guarantees a parent row exists for [code].
  ///
  /// Prices are often cached before `/api/sources` has ever been called, and
  /// the foreign key would reject them. This inserts a stub the real catalogue
  /// later fills in, rather than dropping the constraint.
  Future<void> ensureSource(String code) async {
    await into(priceSources).insert(
      PriceSourcesCompanion.insert(code: code),
      mode: InsertMode.insertOrIgnore,
    );
  }

  // ------------------------------------------------------------- powerbills

  /// Writes a day's intervals, creating the parent source row if needed.
  ///
  /// One transaction, so a failure part-way cannot leave a half-written day
  /// that `recordsExist` would then report as cached.
  Future<void> insertPowerbills(List<PowerbillEntity> powerbills) async {
    if (powerbills.isEmpty) return;
    await transaction(() async {
      for (final code in powerbills.map((p) => p.sourceCode).toSet()) {
        await ensureSource(code);
      }
      await batch(
        (b) => b.insertAllOnConflictUpdate(this.powerbills, powerbills),
      );
    });
  }

  /// Writes a single interval, creating the parent source row if needed.
  Future<void> insertPowerbill(PowerbillEntity powerbill) =>
      insertPowerbills([powerbill]);

  Future<PowerbillEntity?> getPowerbillById(int id) =>
      (select(powerbills)..where((p) => p.id.equals(id))).getSingleOrNull();

  /// Every interval of a day, chronologically.
  ///
  /// Ordered by `startsAt` so callers never re-sort, and so the order is right
  /// for 15-minute rows as well as hourly ones.
  Future<List<PowerbillEntity>> getPowerbillByDate(
    String localDate, {
    String? sourceCode,
  }) {
    final query = select(powerbills)
      ..where((p) => p.localDate.equals(localDate))
      ..orderBy([(p) => OrderingTerm.asc(p.startsAt)]);
    if (sourceCode != null) {
      query.where((p) => p.sourceCode.equals(sourceCode));
    }
    return query.get();
  }

  /// A day's intervals joined to their series.
  ///
  /// Use this where the unit is rendered — it comes from the source row.
  Future<List<PowerbillWithSource>> getPowerbillsWithSource(
    String localDate, {
    String? sourceCode,
  }) async {
    final query =
        select(powerbills).join([
          leftOuterJoin(
            priceSources,
            priceSources.code.equalsExp(powerbills.sourceCode),
          ),
        ])
          ..where(powerbills.localDate.equals(localDate))
          ..orderBy([OrderingTerm.asc(powerbills.startsAt)]);
    if (sourceCode != null) {
      query.where(powerbills.sourceCode.equals(sourceCode));
    }

    final rows = await query.get();
    return rows
        .map(
          (row) => PowerbillWithSource(
            powerbill: row.readTable(powerbills),
            source: row.readTableOrNull(priceSources),
          ),
        )
        .toList();
  }

  /// The interval covering [instant], compared as absolute UTC milliseconds.
  ///
  /// Half-open (`startsAt <= t < endsAt`) so two adjacent intervals can never
  /// both match.
  Future<PowerbillEntity?> getPowerbillAt(
    DateTime instant, {
    String? sourceCode,
  }) {
    final millis = instant.toUtc().millisecondsSinceEpoch;
    final query = select(powerbills)
      ..where(
        (p) =>
            p.startsAt.isSmallerOrEqualValue(millis) &
            p.endsAt.isBiggerThanValue(millis),
      )
      ..orderBy([(p) => OrderingTerm.desc(p.startsAt)])
      ..limit(1);
    if (sourceCode != null) {
      query.where((p) => p.sourceCode.equals(sourceCode));
    }
    return query.getSingleOrNull();
  }

  /// The cheapest interval of the most recent cached day.
  Future<PowerbillEntity?> getCheapestPowerbillToday({String? sourceCode}) {
    final query = select(powerbills)
      ..where((p) => p.cheapest.equals(true))
      ..orderBy([
        (p) => OrderingTerm.desc(p.localDate),
        (p) => OrderingTerm.asc(p.startsAt),
      ])
      ..limit(1);
    if (sourceCode != null) {
      query.where((p) => p.sourceCode.equals(sourceCode));
    }
    return query.getSingleOrNull();
  }

  /// The cheapest interval of one specific day.
  Future<PowerbillEntity?> getCheapestPowerbillByDate(String localDate) =>
      (select(powerbills)
            ..where(
              (p) => p.localDate.equals(localDate) & p.cheapest.equals(true),
            )
            ..orderBy([(p) => OrderingTerm.asc(p.startsAt)])
            ..limit(1))
          .getSingleOrNull();

  Future<List<PowerbillEntity>> getAllCheapestPowerbills() =>
      (select(powerbills)..where((p) => p.cheapest.equals(true))).get();

  Future<List<PowerbillEntity>> getAllPowerbills() =>
      (select(powerbills)
            ..orderBy([(p) => OrderingTerm.asc(p.startsAt)]))
          .get();

  Future<List<PowerbillEntity>> getPowerbillsByDateRange(
    String startDate,
    String endDate, {
    String? sourceCode,
  }) {
    final query = select(powerbills)
      ..where(
        (p) =>
            p.localDate.isBiggerOrEqualValue(startDate) &
            p.localDate.isSmallerOrEqualValue(endDate),
      )
      ..orderBy([(p) => OrderingTerm.asc(p.startsAt)]);
    if (sourceCode != null) {
      query.where((p) => p.sourceCode.equals(sourceCode));
    }
    return query.get();
  }

  /// How many intervals are cached for a day.
  ///
  /// Use this rather than assuming 24 — the wholesale series publishes 96, and
  /// the Spanish DST days have 23 and 25.
  Future<int> countForDate(String localDate, {String? sourceCode}) async {
    final count = powerbills.id.count();
    final query = selectOnly(powerbills)
      ..addColumns([count])
      ..where(powerbills.localDate.equals(localDate));
    if (sourceCode != null) {
      query.where(powerbills.sourceCode.equals(sourceCode));
    }
    final row = await query.getSingleOrNull();
    return row?.read(count) ?? 0;
  }

  /// Whether anything is cached for a day.
  Future<bool> recordsExist(String localDate, {String? sourceCode}) async =>
      await countForDate(localDate, sourceCode: sourceCode) > 0;

  /// Every cached day, oldest first, as plain `yyyy-MM-dd` strings.
  Future<List<String>> getUniqueDates() async {
    final query = selectOnly(powerbills, distinct: true)
      ..addColumns([powerbills.localDate])
      ..orderBy([OrderingTerm.asc(powerbills.localDate)]);
    final rows = await query.get();
    return rows.map((row) => row.read(powerbills.localDate)!).toList();
  }

  Future<void> deletePowerbillByDate(String localDate) =>
      (delete(powerbills)..where((p) => p.localDate.equals(localDate))).go();

  Future<void> deleteAllPowerbills() => delete(powerbills).go();

  Future<void> updatePowerbill(PowerbillEntity powerbill) =>
      update(powerbills).replace(powerbill);

  Future<void> deletePowerbill(PowerbillEntity powerbill) =>
      delete(powerbills).delete(powerbill);

  // ------------------------------------------------------------------ stats

  /// Stores a day's aggregates for one series.
  Future<void> upsertStats(PriceStatsEntity stats) async {
    await transaction(() async {
      await ensureSource(stats.sourceCode);
      await into(dailyPriceStats).insertOnConflictUpdate(stats);
    });
  }

  Future<PriceStatsEntity?> getStats(String sourceCode, String localDate) =>
      (select(dailyPriceStats)..where(
            (s) =>
                s.sourceCode.equals(sourceCode) &
                s.localDate.equals(localDate),
          ))
          .getSingleOrNull();

  /// Every series' aggregates for a day, joined to the series themselves.
  ///
  /// Backs a "PVPC vs wholesale" comparison without one query per source.
  Future<List<({PriceStatsEntity stats, PriceSourceEntity? source})>>
  getStatsForDate(String localDate) async {
    final rows =
        await (select(dailyPriceStats).join([
          leftOuterJoin(
            priceSources,
            priceSources.code.equalsExp(dailyPriceStats.sourceCode),
          ),
        ])..where(dailyPriceStats.localDate.equals(localDate))).get();

    return rows
        .map(
          (row) => (
            stats: row.readTable(dailyPriceStats),
            source: row.readTableOrNull(priceSources),
          ),
        )
        .toList();
  }

  // ---------------------------------------------------------- subscriptions

  /// Replaces this device's topics with [topics].
  ///
  /// A full replace inside one transaction, mirroring the API contract exactly:
  /// `topics` is the complete desired state, so anything omitted is removed.
  /// That makes this idempotent — running it twice leaves the same rows.
  Future<void> setSubscription(String deviceToken, Set<String> topics) async {
    await transaction(() async {
      await into(subscriptions).insertOnConflictUpdate(
        SubscriptionEntity(
          deviceToken: deviceToken,
          syncedAtMillis: DateTime.now().toUtc().millisecondsSinceEpoch,
        ),
      );
      await (delete(subscriptionTopics)
            ..where((t) => t.deviceToken.equals(deviceToken)))
          .go();
      await batch(
        (b) => b.insertAll(subscriptionTopics, [
          for (final topic in topics)
            SubscriptionTopicsCompanion.insert(
              deviceToken: deviceToken,
              topic: topic,
            ),
        ]),
      );
    });
  }

  /// This device's subscribed topics, as wire strings.
  Future<Set<String>> getSubscriptionTopics(String deviceToken) async {
    final rows = await (select(subscriptionTopics)
          ..where((t) => t.deviceToken.equals(deviceToken)))
        .get();
    return rows.map((row) => row.topic).toSet();
  }

  /// Removes this device's subscription.
  ///
  /// The topic rows go with it via `ON DELETE CASCADE` — no second statement,
  /// and no way to leave orphans behind.
  Future<void> clearSubscription(String deviceToken) =>
      (delete(subscriptions)..where((s) => s.deviceToken.equals(deviceToken)))
          .go();
}
