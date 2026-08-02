// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'powerbill_dao.dart';

// ignore_for_file: type=lint
mixin _$PowerbillDaoMixin on DatabaseAccessor<PowerbillDatabase> {
  $PriceSourcesTable get priceSources => attachedDatabase.priceSources;
  $PowerbillsTable get powerbills => attachedDatabase.powerbills;
  $DailyPriceStatsTable get dailyPriceStats => attachedDatabase.dailyPriceStats;
  $SubscriptionsTable get subscriptions => attachedDatabase.subscriptions;
  $SubscriptionTopicsTable get subscriptionTopics =>
      attachedDatabase.subscriptionTopics;
  PowerbillDaoManager get managers => PowerbillDaoManager(this);
}

class PowerbillDaoManager {
  final _$PowerbillDaoMixin _db;
  PowerbillDaoManager(this._db);
  $$PriceSourcesTableTableManager get priceSources =>
      $$PriceSourcesTableTableManager(_db.attachedDatabase, _db.priceSources);
  $$PowerbillsTableTableManager get powerbills =>
      $$PowerbillsTableTableManager(_db.attachedDatabase, _db.powerbills);
  $$DailyPriceStatsTableTableManager get dailyPriceStats =>
      $$DailyPriceStatsTableTableManager(
        _db.attachedDatabase,
        _db.dailyPriceStats,
      );
  $$SubscriptionsTableTableManager get subscriptions =>
      $$SubscriptionsTableTableManager(_db.attachedDatabase, _db.subscriptions);
  $$SubscriptionTopicsTableTableManager get subscriptionTopics =>
      $$SubscriptionTopicsTableTableManager(
        _db.attachedDatabase,
        _db.subscriptionTopics,
      );
}
