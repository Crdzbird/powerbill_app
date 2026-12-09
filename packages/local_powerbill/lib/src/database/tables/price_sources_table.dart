import 'package:drift/drift.dart';

/// The price series catalogue, mirroring `GET /api/sources`.
///
/// This is the parent of every other price table: `Powerbills` and
/// `DailyPriceStats` both reference [PriceSources.code], so a row can never
/// name a series the app has never heard of.
@DataClassName('PriceSourceEntity')
class PriceSources extends Table {
  @override
  String get tableName => 'price_sources';

  /// The stable identifier the API passes as `?source=`, e.g. `ree_pvpc`.
  TextColumn get code => text()();

  /// The human-readable series name.
  TextColumn get name => text().withDefault(const Constant(''))();

  /// `regulated` or `wholesale`.
  TextColumn get kind => text().withDefault(const Constant(''))();

  /// The display unit, consistently `EUR/kWh`.
  ///
  /// **This is the unit to render**, not the row-level `currency` the price
  /// endpoints return. That field is `"eur"` for the API-backed sources and
  /// `"€/kWh"` for the scraped one — a known backend inconsistency.
  TextColumn get unit => text().withDefault(const Constant('EUR/kWh'))();

  /// Whether omitting `?source=` selects this series. True for `ree_pvpc`.
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();

  /// Whether this series should be offered to the user as a choice.
  ///
  /// `tarifaluzhora_pvpc` is the legacy scraped feed, kept only as a
  /// cross-check against `ree_pvpc`, so it is stored but not selectable.
  BoolColumn get isSelectable => boolean().withDefault(const Constant(true))();

  /// [kind] translated for display, in [labelLanguage].
  TextColumn get kindLabel => text().withDefault(const Constant(''))();

  /// The `X-Language` tag the catalogue was fetched in.
  TextColumn get labelLanguage => text().withDefault(const Constant(''))();

  /// When the catalogue holding this row was fetched, or 0 for a stub that
  /// only exists so a price can name its series.
  IntColumn get fetchedAtMillis => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {code};
}
