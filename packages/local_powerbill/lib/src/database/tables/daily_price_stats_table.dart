import 'package:drift/drift.dart';
import 'package:local_powerbill/src/database/tables/price_sources_table.dart';

/// A day's aggregates for one series, from `GET /api/prices/stats`.
///
/// Keyed on `(sourceCode, localDate)` — one row per series per day — and
/// referencing [PriceSources] so a stats row can never describe an unknown
/// series.
///
/// ## min / max / average are nullable, and null is not zero
///
/// When a source published nothing for the day the API sends null for all
/// three, and they are stored as SQL NULL. **Never coalesce them to `0`**: a
/// chart showing 0 EUR/kWh for a missing day is a lie. Branch on whether they
/// are null instead.
@DataClassName('PriceStatsEntity')
class DailyPriceStats extends Table {
  @override
  String get tableName => 'price_stats';

  /// The series these aggregates describe.
  TextColumn get sourceCode =>
      text().references(PriceSources, #code, onDelete: KeyAction.cascade)();

  /// The day, as a plain `yyyy-MM-dd` string.
  TextColumn get localDate => text()();

  /// How many intervals were published.
  ///
  /// 24 for hourly, 96 for the 15-minute wholesale series, and 23 or 25 on the
  /// two Spanish DST days. Never assume a value.
  IntColumn get intervalCount => integer().withDefault(const Constant(0))();

  /// Cheapest interval of the day as an exact decimal string, or NULL when
  /// nothing was published. Can be negative.
  TextColumn get minAmount => text().nullable()();

  /// Dearest interval of the day, or NULL when nothing was published.
  TextColumn get maxAmount => text().nullable()();

  /// Time-weighted mean, or NULL when nothing was published.
  ///
  /// Time-weighted matters: a 15-minute series averaged row-by-row would give
  /// the wrong number for a partially published day, which is why this is
  /// taken from the backend rather than recomputed from cached rows.
  TextColumn get averageAmount => text().nullable()();

  /// When this row was last refreshed from the API.
  IntColumn get fetchedAtMillis => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {sourceCode, localDate};
}
