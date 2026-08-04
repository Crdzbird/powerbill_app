import 'package:dio/dio.dart';
import 'package:remote_powerbill/src/client/attest/attest_store.dart';

/// Attaches the attestation token when there is one.
///
/// Never blocks and never fails a request for the want of a token. Attestation
/// strengthens a call; its absence must not stop one. The signature is not
/// added here — it covers the exact URI and body, so the client computes it
/// per request rather than in an interceptor that sees them after the fact.
final class DioInterceptor extends Interceptor {
  /// Creates the interceptor over an optional [store].
  DioInterceptor({AttestStore? store}) : _store = store;

  final AttestStore? _store;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_store?.token case final token?) {
      options.headers['X-Attest-Token'] = token;
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // A rejected token is worth dropping: it is either expired or no longer
    // trusted, and re-sending it on every later call would keep failing for
    // the same reason.
    if (err.response?.statusCode == 401) _store?.clear();
    return handler.next(err);
  }
}
