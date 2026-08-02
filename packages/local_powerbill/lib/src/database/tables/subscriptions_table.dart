import 'package:drift/drift.dart';

/// A device's push subscription, mirroring `/api/subscriptions`.
@DataClassName('SubscriptionEntity')
class Subscriptions extends Table {
  @override
  String get tableName => 'subscriptions';

  /// The OneSignal id identifying this device.
  TextColumn get deviceToken => text()();

  /// When this row was last reconciled with the backend.
  IntColumn get syncedAtMillis => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {deviceToken};
}

/// The topics a device is subscribed to.
///
/// A join table rather than a delimited string column, because topics are a
/// set: it makes "is this device subscribed to `above_avg`" an indexed lookup
/// instead of a `LIKE`, and the cascade below means clearing a subscription
/// cannot leave its topics behind.
///
/// This also mirrors the API's contract exactly — `topics` is the complete
/// desired state, so replacing the rows for one device in a transaction is the
/// natural local equivalent of one `POST`.
@DataClassName('SubscriptionTopicEntity')
class SubscriptionTopics extends Table {
  @override
  String get tableName => 'subscription_topics';

  /// The device this topic belongs to.
  TextColumn get deviceToken => text().references(
    Subscriptions,
    #deviceToken,
    onDelete: KeyAction.cascade,
  )();

  /// The wire name of the topic, e.g. `lowest_fare` or `above_avg`.
  ///
  /// Stored as the wire string rather than an enum index so a topic this build
  /// does not know about round-trips instead of corrupting into a neighbour.
  TextColumn get topic => text()();

  @override
  Set<Column<Object>> get primaryKey => {deviceToken, topic};
}
