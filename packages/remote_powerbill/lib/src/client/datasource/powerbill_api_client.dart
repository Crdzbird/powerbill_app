part of 'powerbill_api_client_datasource.dart';

/// HTTP client that fetches PowerBill data from the remote API.
/// - [_dio] is the [Dio] instance used to make HTTP requests.
class PowerbillApiClient extends PowerbillApiClientDatasource {
  PowerbillApiClient({
    Dio? dio,
    IsolateRunner? isolate,
    AppSigner? signer,
    DeviceKeys? deviceKeys,
    DateTime Function()? clock,
    AttestStore? attestStore,
    DeviceKeyRenewal? renewal,
    String? Function()? language,
    RequestPolicy? policy,
  }) : _isolate = isolate ?? const ComputeIsolateRunner(),
       attestStore = attestStore ?? AttestStore(),
       deviceKeys = deviceKeys ?? const NoDeviceKeys(),
       renewal = renewal ?? DeviceKeyRenewal(clock: clock),
       _policy = policy ?? const RequestPolicy(),
       _dio =
           dio ??
                 Dio(
                   (policy ?? const RequestPolicy()).options(
                     DartEnvs().baseUrl,
                   ),
                 )
             ..addLoggerInterceptor() {
    _dio.interceptors
      ..add(LanguageInterceptor(tag: language))
      ..add(
        SigningInterceptor(
          signer: signer ?? DeviceKeySigner(keys: this.deviceKeys),
          keys: this.deviceKeys,
          renewal: this.renewal,
          clock: clock,
        ),
      )
      ..add(
        SignatureRetryInterceptor(
          dio: _dio,
          keys: this.deviceKeys,
          renewal: this.renewal,
          store: this.attestStore,
        ),
      );
  }

  /// The [Dio] instance used to make HTTP requests. Its interceptors sign the
  /// guarded endpoints and renew the key when the server turns one down.
  final Dio _dio;

  /// Timeouts, retries, and what an undecodable response turns into.
  final RequestPolicy _policy;

  /// Decides whether turning a response into models is worth an isolate.
  /// See [ComputeIsolateRunner] for the measurements behind its threshold.
  final IsolateRunner _isolate;

  /// The hardware-held key requests are signed with. Shared with
  /// `AttestService`, which registers it.
  final DeviceKeys deviceKeys;

  /// Where the attestation token lives. Shared with `AttestService`, which
  /// fills it, and cleared when the server keeps refusing the key.
  final AttestStore attestStore;

  /// Registers the key again when the server turns it down. The app binds it
  /// to its `AttestService`.
  final DeviceKeyRenewal renewal;

  /// Posts [payload] as JSON. On a guarded endpoint the signing interceptor
  /// encodes it once and signs those bytes.
  Future<Response<Object>> _post(String url, Map<String, Object?> payload) =>
      _dio.post<Object>(
        url,
        data: payload,
        options: Options(contentType: Headers.jsonContentType),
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
  Future<(ApiError?, ApiEnvelope<AttestChallenge>?)> attestChallenge() {
    return _policy.run(() async {
      final result = await _post(EndpointsEnum.attestChallenge.path, {});
      return _unwrapObject(result.data, AttestChallenge.fromMap);
    });
  }

  @override
  Future<(ApiError?, ApiEnvelope<AttestToken>?)> attestVerify({
    required String platform,
    required String challengeId,
    String? keyId,
    String? assertion,
    String? integrityToken,
    Uint8List? deviceKey,
    List<Uint8List>? keyAttestation,
  }) {
    return _policy.run(() async {
      final result = await _post(EndpointsEnum.attestVerify.path, {
        'platform': platform,
        'challenge_id': challengeId,
        'key_id': ?keyId,
        'assertion': ?assertion,
        'integrity_token': ?integrityToken,
        if (deviceKey != null) 'device_key': base64Encode(deviceKey),
        if (keyAttestation != null && keyAttestation.isNotEmpty)
          'key_attestation': keyAttestation.map(base64Encode).toList(),
      });
      return _unwrapObject(result.data, AttestToken.fromMap);
    });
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

  /// Modelled as an array of the per-source aggregate `/api/prices/stats`
  /// returns. docs/swagger.json is the authority on the exact `data` shape;
  /// confirm against it before relying on this call.
  @override
  Future<(ApiError?, ApiEnvelope<List<PriceStats>>?)> fetchPriceComparison({
    DateTime? date,
  }) {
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
  Future<(ApiError?, bool?)> refresh() {
    return _policy.run(() async {
      await _post(EndpointsEnum.refresh.path, {});
      return (null, true);
    });
  }

  /// A 503 is the service saying it is up but degraded, so it reads as
  /// `false` rather than as a failure.
  @override
  Future<(ApiError?, bool?)> health() async {
    try {
      await _dio.get<Object>(EndpointsEnum.health.path);
      return (null, true);
    } on DioException catch (e) {
      final error = ApiError.fromDioException(e);
      if (error.statusCode == 503) return (null, false);
      return (error, null);
    } on Object catch (error) {
      return (ApiError.malformed('Unreadable response: $error'), null);
    }
  }

  /// Issues a GET whose envelope holds a JSON array.
  ///
  /// [decode] must be top-level — see `list_decoders.dart` — so it can run on
  /// a background isolate when the body is big enough to be worth it.
  Future<(ApiError?, ApiEnvelope<List<T>>?)> _getList<T>(
    String url,
    ApiEnvelope<List<T>>? Function(Object? body) decode,
  ) {
    return _policy.run(retry: true, () async {
      final result = await _dio.get<Object>(url);
      final envelope = await _isolate.run(
        decode,
        result.data,
        cost: result.payloadSize,
      );
      if (envelope == null) {
        return (
          const ApiError.malformed(
            'Expected a {data, meta} envelope '
            'with a list payload.',
          ),
          null,
        );
      }
      return (null, envelope);
    });
  }

  /// Issues a GET whose envelope holds a single JSON object.
  Future<(ApiError?, ApiEnvelope<T>?)> _getObject<T>(
    String url,
    T Function(Map<String, dynamic>) itemBuilder,
  ) {
    return _policy.run(retry: true, () async {
      final result = await _dio.get<Object>(url);
      return _unwrapObject(result.data, itemBuilder);
    });
  }

  (ApiError?, ApiEnvelope<T>?) _unwrapObject<T>(
    dynamic body,
    T Function(Map<String, dynamic>) itemBuilder,
  ) {
    final envelope = ApiEnvelopeDecoder.decodeObject(body, itemBuilder);
    if (envelope == null) {
      return (
        const ApiError.malformed(
          'Expected a {data, meta} envelope '
          'with an object payload.',
        ),
        null,
      );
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
  String? _rfc3339(DateTime? instant) => instant?.toUtc().toIso8601String();
}
