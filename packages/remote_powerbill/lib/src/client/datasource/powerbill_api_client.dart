part of 'powerbill_api_client_datasource.dart';

/// HTTP client that fetches PowerBill data from the remote API.
/// - [_dio] is the [Dio] instance used to make HTTP requests.
class PowerbillApiClient extends PowerbillApiClientDatasource {
  PowerbillApiClient({
    Dio? dio,
    IsolateRunner? isolate,
    AppSigner? signer,
    DateTime Function()? clock,
    AttestStore? attestStore,
    String? Function()? language,
  }) : _isolate = isolate ?? const ComputeIsolateRunner(),
       attestStore = attestStore ?? AttestStore(),
       _signer =
           signer ??
           Ed25519AppSigner.fromBase64(DartEnvs().appPrivateKey) ??
           const UnsignedAppSigner(),
       _clock = clock ?? DateTime.now,
       _dio =
           dio ?? Dio(BaseOptions(baseUrl: DartEnvs().baseUrl))
             ..addLoggerInterceptor() {
    // Installed here, not left to callers: one nobody adds never runs.
    _dio.interceptors
      ..add(DioInterceptor(store: this.attestStore))
      ..add(LanguageInterceptor(tag: language));
  }

  /// The [Dio] instance used to make HTTP requests.
  final Dio _dio;

  /// Decides whether turning a response into models is worth an isolate.
  /// See [ComputeIsolateRunner] for the measurements behind its threshold.
  final IsolateRunner _isolate;

  /// Proves to the API that the request came from a build of this app.
  final AppSigner _signer;

  /// Carries the OneSignal user id on the two routes that need it.
  ///
  /// Attached per call rather than by an interceptor. An interceptor would put
  /// it on every request to every route, which is the opposite of the point.
  static const String _deviceTokenHeader = 'X-Device-Token';

  /// Where the attestation token lives. Shared with `AttestService`, which
  /// fills it; this client only reads it.
  final AttestStore attestStore;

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

  /// Signature headers for a bodiless request of [method] to [url].
  ///
  /// [url] is already `path?query` in wire order, which is what the server
  /// rebuilds. A GET has no body, and empty still hashes — the server hashes
  /// empty too, so the field is the digest of no bytes rather than absent.
  Options _signed(
    String url, {
    String method = 'GET',
    Map<String, String> extraHeaders = const {},
  }) => Options(
    headers: {
      ..._signer.headersFor(
        method: method,
        requestUri: url,
        body: Uint8List(0),
        timestamp: _nextSignatureTimestamp(),
      ),
      ...extraHeaders,
    },
  );

  /// Signature headers for a POST, plus the exact bytes they cover.
  ///
  /// The body is encoded here rather than handed to Dio as a map, because the
  /// signature is over the bytes on the wire: if Dio re-encoded the map with
  /// different key order or spacing, the digest would describe a body the
  /// server never received and every POST would fail as a forgery. Encoding
  /// once and sending that string removes the question.
  ({Options options, String body}) _signedPost(
    String url,
    Map<String, dynamic> payload,
  ) {
    final body = jsonEncode(payload);
    return (
      options: Options(
        contentType: Headers.jsonContentType,
        headers: _signer.headersFor(
          method: 'POST',
          requestUri: url,
          body: Uint8List.fromList(utf8.encode(body)),
          timestamp: _nextSignatureTimestamp(),
        ),
      ),
      body: body,
    );
  }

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
  Future<(ApiError?, ApiEnvelope<AttestChallenge>?)> attestChallenge() async {
    try {
      final url = EndpointsEnum.attestChallenge.path;
      final signed = _signedPost(url, const {});
      final result = await _dio.post<Object>(
        url,
        data: signed.body,
        options: signed.options,
      );
      return _unwrapObject(result.data, AttestChallenge.fromMap);
    } on DioException catch (e) {
      return (ApiError.fromDioException(e), null);
    }
  }

  @override
  Future<(ApiError?, ApiEnvelope<AttestToken>?)> attestVerify({
    required String platform,
    required String challengeId,
    String? keyId,
    String? assertion,
    String? integrityToken,
  }) async {
    try {
      final url = EndpointsEnum.attestVerify.path;
      final signed = _signedPost(url, {
        'platform': platform,
        'challenge_id': challengeId,
        // Only the proving platform's fields go on the wire; the other
        // platform's stay absent rather than null.
        'key_id': ?keyId,
        'assertion': ?assertion,
        'integrity_token': ?integrityToken,
      });
      final result = await _dio.post<Object>(
        url,
        data: signed.body,
        options: signed.options,
      );
      return _unwrapObject(result.data, AttestToken.fromMap);
    } on DioException catch (e) {
      return (ApiError.fromDioException(e), null);
    }
  }

  @override
  Future<(ApiError?, ApiEnvelope<Map<String, dynamic>>?)> fetchTermsOfService({
    String? language,
  }) {
    return _getObject(
      EndpointsEnum.legalTerms.path.buildUrl(
        queryParams: _query({'lang': language}),
      ),
      (json) => json,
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
  Future<(ApiError?, ApiEnvelope<GenerationMix>?)> fetchGenerationMix({
    DateTime? date,
  }) {
    return _getObject(
      EndpointsEnum.generation.path.buildUrl(
        queryParams: _query({'date': _day(date)}),
      ),
      GenerationMix.fromMap,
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
      final url = EndpointsEnum.refresh.path;
      final signed = _signedPost(url, const {});
      await _dio.post<Object>(url, data: signed.body, options: signed.options);
      return (null, true);
    } on DioException catch (e) {
      return (ApiError.fromDioException(e), null);
    }
  }

  @override
  Future<(ApiError?, ApiEnvelope<Subscription>?)> subscribe({
    required String deviceToken,
    required Set<String> topics,
  }) async {
    try {
      final url = EndpointsEnum.subscriptions.path;
      // The full desired state every time. Anything omitted is unsubscribed,
      // which is what makes this idempotent.
      final signed = _signedPost(
        url,
        Subscription(deviceToken: deviceToken, topics: topics).toMap,
      );
      final result = await _dio.post<Object>(
        url,
        data: signed.body,
        options: signed.options,
      );
      return _unwrapObject(result.data, Subscription.fromMap);
    } on DioException catch (e) {
      return (ApiError.fromDioException(e), null);
    }
  }

  @override
  Future<(ApiError?, ApiEnvelope<Subscription>?)> fetchSubscription(
    String deviceToken,
  ) async {
    try {
      const url = EndpointsEnum.subscriptions;
      final result = await _dio.get<Object>(
        url.path,
        options: _signed(
          url.path,
          extraHeaders: {_deviceTokenHeader: deviceToken},
        ),
      );
      return _unwrapObject(result.data, Subscription.fromMap);
    } on DioException catch (e) {
      return (ApiError.fromDioException(e), null);
    }
  }

  @override
  Future<(ApiError?, bool?)> unsubscribe(String deviceToken) async {
    try {
      const url = EndpointsEnum.subscriptions;
      await _dio.delete<Object>(
        url.path,
        options: _signed(
          url.path,
          method: 'DELETE',
          extraHeaders: {_deviceTokenHeader: deviceToken},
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
