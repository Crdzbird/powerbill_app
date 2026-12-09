import 'package:dio/dio.dart';
import 'package:remote_powerbill/src/models/api_error.dart';

/// How long the client waits on the network, and when it tries again.
///
/// A connection that stalls without dropping would otherwise keep a screen on
/// its loading state until the operating system gives up on the socket.
final class RequestPolicy {
  /// A policy with the given timeouts, attempts and pause between attempts.
  const factory RequestPolicy({
    Duration connectTimeout,
    Duration sendTimeout,
    Duration receiveTimeout,
    int attempts,
    Duration backoff,
  }) = RequestPolicy._;

  const RequestPolicy._({
    this.connectTimeout = const Duration(seconds: 10),
    this.sendTimeout = const Duration(seconds: 15),
    this.receiveTimeout = const Duration(seconds: 20),
    this.attempts = 2,
    this.backoff = const Duration(milliseconds: 600),
  });

  /// Longest wait for the connection to open.
  final Duration connectTimeout;

  /// Longest wait for the request body to go out.
  final Duration sendTimeout;

  /// Longest wait between bytes of the response.
  final Duration receiveTimeout;

  /// Tries a retryable request gets, the first one included.
  final int attempts;

  /// Pause before each retry, doubled every time.
  final Duration backoff;

  /// The base options for a client of [baseUrl] with these timeouts.
  BaseOptions options(String baseUrl) => BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: connectTimeout,
    sendTimeout: sendTimeout,
    receiveTimeout: receiveTimeout,
  );

  /// Runs [call], retrying a connection that never opened when [retry] is set.
  ///
  /// [call] must build its request from scratch, signature included, because
  /// the server refuses a signature it has already seen. A failure that is
  /// not a [DioException], such as a captive portal's HTML page that does not
  /// decode, comes back as [ApiError.malformed] instead of escaping.
  Future<(ApiError?, T?)> run<T>(
    Future<(ApiError?, T?)> Function() call, {
    bool retry = false,
  }) async {
    var pause = backoff;
    for (var attempt = 1; ; attempt++) {
      try {
        return await call();
      } on DioException catch (exception) {
        if (!retry || attempt >= attempts || !_neverConnected(exception)) {
          return (ApiError.fromDioException(exception), null);
        }
      } on Object catch (error) {
        return (ApiError.malformed('Unreadable response: $error'), null);
      }
      await Future<void>.delayed(pause);
      pause *= 2;
    }
  }

  static bool _neverConnected(DioException exception) =>
      exception.type == DioExceptionType.connectionError ||
      exception.type == DioExceptionType.connectionTimeout;
}
