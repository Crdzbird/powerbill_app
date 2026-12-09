import 'package:dio/dio.dart';
import 'package:remote_powerbill/src/client/attest/attest_store.dart';

/// Starts a new device-key registration when the server turns a request
/// down.
///
/// A 401 means the server did not accept this request's signature: no key,
/// an unknown or expired one. Clearing the store tells `AttestRecovery` to
/// register again. Signing itself is not done here: the signature covers the
/// exact URI and body, so the client computes it per request.
final class DioInterceptor extends Interceptor {
  /// Creates the interceptor over an optional [_store].
  DioInterceptor({this._store});

  final AttestStore? _store;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) _store?.clear();
    return handler.next(err);
  }
}
