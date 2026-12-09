import 'package:clock/clock.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_repository/src/in_flight.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// The series catalogue, kept in the database and asked for once a day.
///
/// `GET /api/sources` used to go out on every cold start and on every Compare
/// load, for a list that changes when the backend ships a series. A copy
/// fetched in the current language within [freshFor] is served as it is. An
/// older one is refreshed, and still served when the refresh fails.
final class SourceCatalogue {
  /// Creates the catalogue over the API and the cache.
  factory SourceCatalogue({
    required PowerbillApiClientDatasource api,
    required PowerbillDao dao,
  }) = SourceCatalogue._;

  SourceCatalogue._({required this._api, required this._dao});

  /// How long a fetched catalogue is served without asking again.
  static const Duration freshFor = Duration(hours: 24);

  final PowerbillApiClientDatasource _api;
  final PowerbillDao _dao;
  final InFlight<String, (ApiError?, List<PriceSource>?)> _reads = InFlight();

  /// The catalogue, from the cache when it is fresh and from the API when not.
  Future<(ApiError?, List<PriceSource>?)> read() =>
      _reads.run(_language, _read);

  String get _language => ApiLanguage.tag ?? '';

  Future<(ApiError?, List<PriceSource>?)> _read() async {
    final cached = await _dao.getFetchedSources();
    final kept = cached.map(_toSource).toList();
    if (cached.isNotEmpty && cached.every(_isFresh)) return (null, kept);

    final (error, envelope) = await _api.fetchSources();
    if (envelope != null) {
      await _store(envelope.data);
      return (null, envelope.data);
    }
    if (kept.isNotEmpty) return (null, kept);
    return (error, null);
  }

  bool _isFresh(PriceSourceEntity row) {
    final age = clock.now().difference(
      DateTime.fromMillisecondsSinceEpoch(row.fetchedAtMillis),
    );
    return row.labelLanguage == _language && !age.isNegative && age < freshFor;
  }

  Future<void> _store(List<PriceSource> sources) async {
    if (sources.isEmpty) return;
    final fetchedAt = clock.now().millisecondsSinceEpoch;
    await _dao.upsertSources([
      for (final source in sources)
        PriceSourceEntity(
          code: source.code,
          name: source.name,
          kind: source.kind,
          unit: source.unit,
          isDefault: source.isDefault,
          isSelectable: source.isUserSelectable,
          kindLabel: source.kindLabel,
          labelLanguage: _language,
          fetchedAtMillis: fetchedAt,
        ),
    ]);
  }

  PriceSource _toSource(PriceSourceEntity row) => PriceSource(
    code: row.code,
    name: row.name,
    kind: row.kind,
    kindLabel: row.kindLabel,
    unit: row.unit,
    isDefault: row.isDefault,
  );
}
