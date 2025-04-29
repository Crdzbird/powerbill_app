part of 'powerbill_api_client_datasource.dart';

/// HTTP client that fetches [Powerbill] from a remote server.
/// - [_dio] is the [Dio] instance used to make HTTP requests.
class PowerbillApiClient extends PowerbillApiClientDatasource {
  PowerbillApiClient({Dio? dio})
    : _dio =
          dio ?? Dio(BaseOptions(baseUrl: DartEnvs().baseUrl))
            ..addLoggerInterceptor();

  /// The [Dio] instance used to make HTTP requests.
  final Dio _dio;

  /// Fetches a List of [Powerbill] from a remote server.
  @override
  Future<(String? error, List<Powerbill>? success)> fetchPowerbills() async {
    try {
      final result = await _dio.get<Object>(
        EndpointsEnum.fetchPowerbills.path.buildUrl(),
      );
      return (null, Powerbill.fromJsonList(result.data));
    } on DioException catch (e) {
      return (e.message, null);
    }
  }

  @override
  Future<(String?, List<Powerbill>?)> fetchPowerbillsByDate(
    DateTime? date,
  ) async {
    try {
      final result = await _dio.get<Object>(
        EndpointsEnum.fetchPowerbills.path.buildUrl(
          queryParams:
              date != null
                  ? {'date': date.custom(dateFormat: 'yyyy-MM-dd')}
                  : {},
        ),
      );
      return (null, Powerbill.fromJsonList(result.data));
    } on DioException catch (e) {
      return (e.message, null);
    }
  }
}
