part of 'powerbill_api_client_datasource.dart';

/// HTTP client that fetches PowerBill data from the remote API.
/// - [_dio] is the [Dio] instance used to make HTTP requests.
class PowerbillApiClient extends PowerbillApiClientDatasource {
  PowerbillApiClient({
    Dio? dio,
    IsolateRunner? isolate,
    AppSigner? signer,
    DateTime Function()? clock,
  }) : _isolate = isolate ?? const ComputeIsolateRunner(),
       _signer =
           signer ??
           Ed25519AppSigner.fromBase64(DartEnvs().appPrivateKey) ??
           const UnsignedAppSigner(),
       _clock = clock ?? DateTime.now,
       _dio =
           dio ?? Dio(BaseOptions(baseUrl: DartEnvs().baseUrl))
             ..addLoggerInterceptor();

  /// The [Dio] instance used to make HTTP requests.
  final Dio _dio;

  /// Decides whether turning a response into models is worth an isolate.
  /// See [ComputeIsolateRunner] for the measurements behind its threshold.
  final IsolateRunner _isolate;

  /// Proves to the API that the request came from a build of this app.
  final AppSigner _signer;

  final DateTime Function() _clock;
  int _lastSignatureTimestamp = 0;

  /// A strictly increasing unix-second for signatures.
  ///
  /// Two identical requests inside one wall-clock second would sign the same
  /// canonical string and produce the same signature, which the server cannot
  /// tell from a replay — so it rejects the second one. Bumping past the last
  /// value keeps a rapid retry distinguishable.
  int _nextSignatureTimestamp() {
    final now = _clock().millisecondsSinceEpoch ~/ 1000;
    final bumped = _lastSignatureTimestamp + 1;
    return _lastSignatureTimestamp = now > bumped ? now : bumped;
  }

  /// Signature headers for a GET of [url].
  ///
  /// [url] is already `path?query` in wire order, which is what the server
  /// rebuilds. Every request here is a GET, so the body is empty — and empty
  /// still hashes, because the server hashes empty too.
  Options _signed(String url) => Options(
    headers: _signer.headersFor(
      method: 'GET',
      requestUri: url,
      body: Uint8List(0),
      timestamp: _nextSignatureTimestamp(),
    ),
  );

  @override
  Future<(ApiError?, ApiEnvelope<List<Powerbill>>?)> fetchPowerbills({
    String? source,
    DateTime? date,
    String? localDate,
    DateTime? start,
    DateTime? end,
    PriceResolutionEnum? resolution,
  }) {
    return _getList(
      EndpointsEnum.fetchPowerbills.path.buildUrl(
        queryParams: _query({
          'source': source,
          'date': localDate ?? _day(date),
          'start': _rfc3339(start),
          'end': _rfc3339(end),
          'resolution': resolution?.wire,
        }),
      ),
      decodePowerbills,
    );
  }

  @override
  Future<(ApiError?, ApiEnvelope<List<Powerbill>>?)> fetchPowerbillsByDate(
    DateTime date, {
    String? source,
    PriceResolutionEnum? resolution,
  }) {
    return fetchPowerbills(date: date, source: source, resolution: resolution);
  }

  @override
  Future<(ApiError?, ApiEnvelope<List<Powerbill>>?)> fetchPowerbillsByLocalDate(
    String localDate, {
    String? source,
    PriceResolutionEnum? resolution,
  }) {
    return fetchPowerbills(
      localDate: localDate,
      source: source,
      resolution: resolution,
    );
  }

  @override
  Future<(ApiError?, ApiEnvelope<Map<String, dynamic>>?)> fetchPrivacyPolicy({
    String? language,
  }) {
    return _getObject(
      EndpointsEnum.legalPrivacy.path.buildUrl(
        queryParams: _query({'lang': language}),
      ),
      (json) => json,
    );
  }

  @override
  Future<(ApiError?, ApiEnvelope<Powerbill>?)> fetchPowerbillById(int id) {
    return _getObject(
      EndpointsEnum.powerbillById.path.buildUrl(
        pathParams: {'id': '$id'},
      ),
      Powerbill.fromMap,
    );
  }

  @override
  Future<(ApiError?, ApiEnvelope<Powerbill>?)> fetchCurrentPrice({
    String? source,
  }) {
    return _getObject(
      EndpointsEnum.currentPrice.path.buildUrl(
        queryParams: _query({'source': source}),
      ),
      Powerbill.fromMap,
    );
  }

  @override
  Future<(ApiError?, ApiEnvelope<Powerbill>?)> fetchCheapestPrice({
    String? source,
    DateTime? date,
  }) {
    return _getObject(
      EndpointsEnum.cheapestPrice.path.buildUrl(
        queryParams: _query({'source': source, 'date': _day(date)}),
      ),
      Powerbill.fromMap,
    );
  }

  @override
  Future<(ApiError?, ApiEnvelope<PriceStats>?)> fetchPriceStats({
    String? source,
    DateTime? date,
  }) {
    return _getObject(
      EndpointsEnum.priceStats.path.buildUrl(
        queryParams: _query({'source': source, 'date': _day(date)}),
      ),
      PriceStats.fromMap,
    );
  }

  @override
  Future<(ApiError?, ApiEnvelope<List<PriceStats>>?)> fetchPriceComparison({
    DateTime? date,
  }) {
    // VERIFY: /api/prices/compare is documented as "every source side by
    // side" but docs/swagger.json is the authority on its exact `data` shape.
    // Modelled here as an array of the same per-source aggregate object that
    // /api/prices/stats returns. Confirm against the OpenAPI document before
    // relying on this call.
    return _getList(
      EndpointsEnum.priceCompare.path.buildUrl(
        queryParams: _query({'date': _day(date)}),
      ),
      decodePriceStats,
    );
  }

  @override
  Future<(ApiError?, ApiEnvelope<List<PriceSource>>?)> fetchSources() {
    return _getList(EndpointsEnum.sources.path, decodePriceSources);
  }

  @override
  Future<(ApiError?, ApiEnvelope<PriceSource>?)> fetchSourceByCode(
    String code,
  ) {
    return _getObject(
      EndpointsEnum.sourceByCode.path.buildUrl(pathParams: {'code': code}),
      PriceSource.fromMap,
    );
  }

  @override
  Future<(ApiError?, bool?)> refresh() async {
    try {
      // POST, not GET — this changed with the backend rewrite.
      await _dio.post<Object>(EndpointsEnum.refresh.path);
      return (null, true);
    } on DioException catch (e) {
      return (ApiError.fromDioException(e), null);
    }
  }

  @override
  Future<(ApiError?, ApiEnvelope<Subscription>?)> subscribe({
    required String deviceToken,
    required Set<SubscriptionTopic> topics,
  }) async {
    try {
      final result = await _dio.post<Object>(
        EndpointsEnum.subscriptions.path,
        // The full desired state every time. Anything omitted is
        // unsubscribed, which is what makes this idempotent.
        data: Subscription(deviceToken: deviceToken, topics: topics).toMap,
      );
      return _unwrapObject(result.data, Subscription.fromMap);
    } on DioException catch (e) {
      return (ApiError.fromDioException(e), null);
    }
  }

  @override
  Future<(ApiError?, ApiEnvelope<Subscription>?)> fetchSubscription(
    String deviceToken,
  ) {
    return _getObject(
      EndpointsEnum.subscriptionByToken.path.buildUrl(
        pathParams: {'token': deviceToken},
      ),
      Subscription.fromMap,
    );
  }

  @override
  Future<(ApiError?, bool?)> unsubscribe(String deviceToken) async {
    try {
      await _dio.delete<Object>(
        EndpointsEnum.subscriptionByToken.path.buildUrl(
          pathParams: {'token': deviceToken},
        ),
      );
      return (null, true);
    } on DioException catch (e) {
      return (ApiError.fromDioException(e), null);
    }
  }

  @override
  Future<(ApiError?, bool?)> health() async {
    try {
      await _dio.get<Object>(EndpointsEnum.health.path);
      return (null, true);
    } on DioException catch (e) {
      final error = ApiError.fromDioException(e);
      // 503 is a documented, meaningful answer here: the service is up and
      // telling us it is degraded. Report that as `false`, not as a failure.
      if (error.statusCode == 503) return (null, false);
      return (error, null);
    }
  }

  /// Issues a GET whose envelope holds a JSON array.
  ///
  /// [decode] must be top-level — see `list_decoders.dart` — so it can run on
  /// a background isolate when the body is big enough to be worth it.
  Future<(ApiError?, ApiEnvelope<List<T>>?)> _getList<T>(
    String url,
    ApiEnvelope<List<T>>? Function(Object? body) decode,
  ) async {
    try {
      final result = await _dio.get<Object>(url, options: _signed(url));
      final envelope = await _isolate.run(
        decode,
        result.data,
        cost: result.payloadSize,
      );
      if (envelope == null) {
        return (const ApiError.malformed('Expected a {data, meta} envelope '
            'with a list payload.'), null);
      }
      return (null, envelope);
    } on DioException catch (e) {
      return (ApiError.fromDioException(e), null);
    }
  }

  /// Issues a GET whose envelope holds a single JSON object.
  Future<(ApiError?, ApiEnvelope<T>?)> _getObject<T>(
    String url,
    T Function(Map<String, dynamic>) itemBuilder,
  ) async {
    try {
      final result = await _dio.get<Object>(url, options: _signed(url));
      return _unwrapObject(result.data, itemBuilder);
    } on DioException catch (e) {
      return (ApiError.fromDioException(e), null);
    }
  }

  (ApiError?, ApiEnvelope<T>?) _unwrapObject<T>(
    dynamic body,
    T Function(Map<String, dynamic>) itemBuilder,
  ) {
    final envelope = ApiEnvelopeDecoder.decodeObject(body, itemBuilder);
    if (envelope == null) {
      return (const ApiError.malformed('Expected a {data, meta} envelope '
          'with an object payload.'), null);
    }
    return (null, envelope);
  }

  /// Drops null values so absent parameters are simply not sent.
  Map<String, String> _query(Map<String, String?> params) {
    final query = <String, String>{};
    for (final entry in params.entries) {
      final value = entry.value;
      if (value != null && value.isNotEmpty) query[entry.key] = value;
    }
    return query;
  }

  /// Formats a calendar day as `yyyy-MM-dd`.
  String? _day(DateTime? date) => date?.custom(dateFormat: 'yyyy-MM-dd');

  /// Formats an instant as RFC 3339 **with an explicit offset**.
  ///
  /// `.toUtc()` first is what guarantees the trailing `Z`. Serialising a
  /// local [DateTime] would emit no offset at all, and the API rejects that
  /// with a `400` rather than guessing at the zone.
  String? _rfc3339(DateTime? instant) =>
      instant?.toUtc().toIso8601String();
}
