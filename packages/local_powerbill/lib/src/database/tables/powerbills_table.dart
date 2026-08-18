import 'package:drift/drift.dart';
import 'package:local_powerbill/src/database/converters/utc_date_time_converter.dart';
import 'package:local_powerbill/src/database/tables/price_sources_table.dart';

/// One priced interval of a day.
///
/// ## Display fields are stored, not derived
///
/// `localDate`, `localStartTime`, `localEndTime` and `hourLabel` arrive from
/// the API already rendered in the publication zone and are persisted verbatim.
/// A device outside Madrid cannot re-derive them from [startsAt] — Dart's
/// [DateTime] knows only UTC and the device's own zone — so the offline read
/// path renders identically to the online one only because they are stored.
@DataClassName('PowerbillEntity')
@TableIndex(
  name: 'idx_powerbills_source_day',
  columns: {#sourceCode, #localDate},
)
@TableIndex(name: 'idx_powerbills_starts_at', columns: {#startsAt})
@TableIndex(name: 'idx_powerbills_cheapest', columns: {#cheapest})
class Powerbills extends Table {
  @override
  String get tableName => 'powerbills';

  /// The interval id.
  ///
  /// The primary key on its own, not composed with [sourceCode]: the API
  /// exposes `GET /api/powerbills/{id}` as a single-interval lookup with no
  /// source parameter, which only works if ids are unique across every series.
  IntColumn get id => integer()();

  /// The series this interval belongs to.
  ///
  /// A real foreign key. Deleting a source removes its cached prices, so the
  /// cache can never hold orphaned intervals attributed to a series that is
  /// no longer offered.
  TextColumn get sourceCode =>
      text().references(PriceSources, #code, onDelete: KeyAction.cascade)();

  /// Absolute instant this interval begins, held in UTC.
  ///
  /// For ordering and "is this happening now" only — never for display.
  IntColumn get startsAt => integer().map(const UtcDateTimeConverter())();

  /// Absolute instant this interval ends, held in UTC.
  IntColumn get endsAt => integer().map(const UtcDateTimeConverter())();

  /// The price as the exact decimal string the API sent, e.g. `"0.20669"`.
  ///
  /// TEXT, not REAL. Prices run to five decimal places, small differences
  /// matter, and they can be negative — a `double` column would quietly round
  /// the fifth decimal away.
  TextColumn get amount => text()();

  /// The price already rendered for a language, e.g. `"0,23052 €/kWh"`.
  ///
  /// Stored for the same reason [localStartTime] and [hourLabel] are: the
  /// offline read path can only render identically to the online one if the
  /// server's rendering is kept. The client cannot re-derive this — it does
  /// not know the language's separators, the currency symbol or the unit.
  ///
  /// Unlike the other display fields this one is **language-dependent**, so a
  /// row cached in Catalan still says Catalan after the user switches to
  /// German, until the next fetch replaces it. Empty on rows cached before it
  /// existed, which is why every read site falls back to formatting [amount].
  TextColumn get amountLabel => text().withDefault(const Constant(''))();

  /// The same price with consumer tax added, as the server computed it.
  ///
  /// Stored rather than derived: the client used to multiply by a hard-coded
  /// 1.21, right until the day Spanish VAT moves by decree. Empty on rows
  /// cached before this column, and on wholesale, where consumer tax does not
  /// apply. Empty rather than zero, since a zero would read as free power.
  TextColumn get amountWithTax => text().withDefault(const Constant(''))();

  /// That figure rendered for a language, with [amountLabel]'s caveat.
  TextColumn get amountWithTaxLabel => text().withDefault(const Constant(''))();

  /// The tariff day, e.g. `"2026-08-02"`. A date, not a moment.
  ///
  /// The lookup key for every by-day query: a plain string comparison with no
  /// timezone semantics to get wrong.
  TextColumn get localDate => text()();

  /// Wall-clock start in the publication zone, e.g. `"12:00"`. Print as-is.
  TextColumn get localStartTime => text().withDefault(const Constant(''))();

  /// Wall-clock end in the publication zone, e.g. `"13:00"`. Print as-is.
  TextColumn get localEndTime => text().withDefault(const Constant(''))();

  /// The publisher's label, e.g. `"12-13h"` — or `"00:00-00:15"` on the
  /// 15-minute wholesale series. Do not parse it; display it.
  TextColumn get hourLabel => text().withDefault(const Constant(''))();

  /// Whether this is the cheapest interval of its day.
  BoolColumn get cheapest => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
