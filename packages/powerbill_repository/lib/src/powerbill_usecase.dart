part of 'powerbill_repository.dart';

/// Implements [PowerbillRepository] over the remote API plus the local cache.
///
/// [PowerbillApiClientDatasource] fetches from the server, [PowerbillDao]
/// reads and writes the cache.
class PowerbillUsecase extends PowerbillRepository {
  PowerbillUsecase({
    required this._powerbillApiClient,
    required this._powerbillDao,
  });

  final PowerbillApiClientDatasource _powerbillApiClient;
  final PowerbillDao _powerbillDao;
  final PowerbillTransformer _transformer = PowerbillTransformer();

  @override
  Future<String> currentTariffDay({DateTime? now}) async {
    final instant = now ?? DateTime.now();

    // Cache first, and usually last. The interval covering this instant
    // already carries the tariff day it belongs to, and that string came from
    // the API — so a device that has ever synced gets the right answer with no
    // network call, and keeps getting it offline.
    final cached = await _powerbillDao.getPowerbillAt(instant);
    if (cached != null && cached.localDate.isNotEmpty) return cached.localDate;

    // Nothing covering now. Ask the backend, which knows the publication zone.
    // This also warms the cache, so the next call takes the branch above.
    final result = await _powerbillApiClient.fetchCurrentPrice();
    final row = result.$2?.data;
    if (row != null && row.localDate.isNotEmpty) {
      await _powerbillDao.insertPowerbill(_transformer.toEntity(row));
      return row.localDate;
    }

    // Offline with an empty cache, or nothing ingested yet. The device's own
    // date is the only thing left; it is right for users in Spain, which is
    // everyone this app is for, and it is what the app did before this method
    // existed — so this is a floor, not a regression.
    return instant.asLocalDate;
  }

  @override
  Future<(ApiError?, List<PowerbillEntity>?)> fetch({
    String? source,
    PriceResolutionEnum? resolution,
  }) async {
    final result = await _powerbillApiClient.fetchPowerbills(
      source: source,
      resolution: resolution,
    );
    return _store(result, fallbackDate: null);
  }

  @override
  Future<(ApiError?, List<PowerbillEntity>?)> fetchByDate(
    String localDate, {
    String? source,
    PriceResolutionEnum? resolution,
  }) async {
    final result = await _powerbillApiClient.fetchPowerbillsByLocalDate(
      localDate,
      source: source,
      resolution: resolution,
    );
    return _store(result, fallbackDate: localDate);
  }

  /// Persists a successful fetch, or falls back to the cache on failure.
  ///
  /// The old implementation returned `(null, cachedRows)` on every remote
  /// failure, so a `400` looked identical to a success with no data and the
  /// UI could never tell the user anything went wrong. Now the error is only
  /// swallowed when the cache genuinely has something to show instead.
  Future<(ApiError?, List<PowerbillEntity>?)> _store(
    (ApiError?, ApiEnvelope<List<Powerbill>>?) result, {
    required String? fallbackDate,
  }) async {
    final error = result.$1;
    if (error != null) {
      final cached = fallbackDate == null
          ? <PowerbillEntity>[]
          : await _powerbillDao.getPowerbillByDate(fallbackDate);
      if (cached.isNotEmpty) return (null, cached);
      return (error, null);
    }

    final rows = result.$2?.data ?? const <Powerbill>[];
    final entities = _transformer.toEntityList(rows);
    if (entities.isNotEmpty) await _powerbillDao.insertPowerbills(entities);
    return (null, entities);
  }

  @override
  Future<(ApiError?, List<PowerbillEntity>?)> fetchRange({
    required String fromLocalDate,
    required String toLocalDate,
    String? source,
  }) async {
    final from = fromLocalDate.asCalendarDate;
    final to = toLocalDate.asCalendarDate;
    if (from == null || to == null) {
      return (
        const ApiError.malformed('Range bounds must be yyyy-MM-dd.'),
        null,
      );
    }

    // Asked for without bounds, and answered from the database.
    //
    // This used to send `start` and `end` around the month. Measured against
    // the live API they select an hourly instant, not a span: 2020 to 2030
    // returns zero rows, `start` alone returns one. So History rendered "no
    // prices published" over a server that had the prices. Unbounded, the same
    // endpoint returns everything it holds.
    //
    // Answering from the cache is the point rather than a detail. The server
    // keeps ten days; the device keeps everything it has ever seen, so a month
    // the API can no longer serve is still there. History improves by use.
    final result = await _powerbillApiClient.fetchPowerbills(source: source);

    // A failed refresh is not a failed read. Whatever was banked still stands,
    // and only an empty cache makes the error the user's problem.
    if (result.$1 case final error?) {
      final cached = await _powerbillDao.getPowerbillsByDateRange(
        fromLocalDate,
        toLocalDate,
      );
      if (cached.isNotEmpty) return (null, cached);
      return (error, null);
    }

    final entities = _transformer.toEntityList(
      result.$2?.data ?? const <Powerbill>[],
    );
    if (entities.isNotEmpty) await _powerbillDao.insertPowerbills(entities);

    return (
      null,
      await _powerbillDao.getPowerbillsByDateRange(fromLocalDate, toLocalDate),
    );
  }

  @override
  Future<List<PowerbillEntity>> getPowerbillByDate(String localDate) =>
      _powerbillDao.getPowerbillByDate(localDate);

  @override
  Future<bool> recordsExist(String localDate) =>
      _powerbillDao.recordsExist(localDate);

  @override
  Future<int> countForDate(String localDate) =>
      _powerbillDao.countForDate(localDate);

  @override
  Future<PowerbillEntity?> getCheapestPowerbillToday() =>
      _powerbillDao.getCheapestPowerbillToday();

  @override
  Future<List<String>> getAvailableDays() => _powerbillDao.getUniqueDates();

  @override
  Future<(ApiError?, PowerbillEntity?)> currentPrice({String? source}) async {
    final result = await _powerbillApiClient.fetchCurrentPrice(source: source);
    final envelope = result.$2;
    if (envelope != null) {
      final entity = _transformer.toEntity(envelope.data);
      await _powerbillDao.insertPowerbill(entity);
      return (null, entity);
    }

    // Offline, or nothing ingested yet. Scan the cache for an interval that
    // covers this instant — an absolute comparison, so it is right whatever
    // the device's timezone is.
    final cached = await _powerbillDao.getPowerbillAt(DateTime.now());
    if (cached != null) return (null, cached);
    return (result.$1, null);
  }

  @override
  Future<(ApiError?, PriceStats?)> statsFor(
    String localDate, {
    String? source,
  }) async {
    final result = await _powerbillApiClient.fetchPriceStats(
      source: source,
      date: _asCalendarDay(localDate),
    );
    return (result.$1, result.$2?.data);
  }

  @override
  Future<(ApiError?, List<PriceStats>?)> compareSources(
    String localDate,
  ) async {
    final result = await _powerbillApiClient.fetchPriceComparison(
      date: _asCalendarDay(localDate),
    );
    return (result.$1, result.$2?.data);
  }

  @override
  Future<(ApiError?, List<PriceSource>?)> sources() async {
    final result = await _powerbillApiClient.fetchSources();
    return (result.$1, result.$2?.data);
  }

  @override
  Future<(ApiError?, List<NotificationTopic>?)> topics() async {
    final result = await _powerbillApiClient.fetchTopics();
    return (result.$1, result.$2?.data.where((t) => t.isValid).toList());
  }

  @override
  Future<(ApiError?, bool?)> refresh() => _powerbillApiClient.refresh();

  @override
  Future<(ApiError?, Subscription?)> setSubscription({
    required String deviceToken,
    required Set<String> topics,
  }) async {
    final result = await _powerbillApiClient.subscribe(
      deviceToken: deviceToken,
      topics: topics,
    );
    return (result.$1, result.$2?.data);
  }

  @override
  Future<(ApiError?, Subscription?)> getSubscription(
    String deviceToken,
  ) async {
    final result = await _powerbillApiClient.fetchSubscription(deviceToken);
    return (result.$1, result.$2?.data);
  }

  @override
  Future<(ApiError?, bool?)> clearSubscription(String deviceToken) =>
      _powerbillApiClient.unsubscribe(deviceToken);

  /// Reads a `yyyy-MM-dd` string back into a [DateTime] for the endpoints
  /// that still take one.
  ///
  /// A pure calendar round-trip: `DateTime.parse` on a date-only string yields
  /// local midnight, whose year/month/day are exactly the ones parsed, and the
  /// client formats those same fields straight back out. No zone conversion
  /// happens at any point.
  DateTime? _asCalendarDay(String localDate) => DateTime.tryParse(localDate);
}
