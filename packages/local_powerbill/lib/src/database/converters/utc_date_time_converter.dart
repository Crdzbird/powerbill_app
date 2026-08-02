import 'package:drift/drift.dart';

/// Stores a [DateTime] as UTC milliseconds since epoch.
///
/// ## Why not drift's built-in `dateTime()` column
///
/// Drift's default `DateTimeColumn` stores unix **seconds** and decodes them
/// back into the device's local zone. Both are wrong for this app:
///
/// - The entity's contract is that `startsAt`/`endsAt` are absolute instants
///   held in UTC. A local-decoded row breaks that invariant the moment it
///   comes back out of the cache.
/// - `DateTime ==` compares `isUtc` as well as the instant, so a local-decoded
///   row compares unequal to the identical row straight from the API — every
///   cache read would then look like a state change and rebuild the UI.
/// - Second precision is enough today, but millisecond storage costs nothing
///   and removes a silent rounding step.
///
/// Milliseconds also make the SQL comparisons in `getPowerbillAt` a plain
/// integer range check, which is exactly what an index wants.
class UtcDateTimeConverter extends TypeConverter<DateTime, int> {
  const UtcDateTimeConverter();

  @override
  int toSql(DateTime value) => value.toUtc().millisecondsSinceEpoch;

  @override
  DateTime fromSql(int fromDb) =>
      DateTime.fromMillisecondsSinceEpoch(fromDb, isUtc: true);
}
