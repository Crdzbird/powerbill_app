import 'package:device_key/device_key.dart';
import 'package:dio/dio.dart';
import 'package:remote_powerbill/src/client/attest/attest_store.dart';
import 'package:remote_powerbill/src/client/attest/device_key_renewal.dart';
import 'package:remote_powerbill/src/client/interceptors/signed_route.dart';
import 'package:remote_powerbill/src/client/signing/device_key_signer.dart';

/// Reads the server's answer to a signed request and, when it turned the
/// signature down, renews the key and sends the request once more.
///
/// Only a 401 carrying one of the four device-signature codes, on a guarded
/// endpoint, counts; anything else passes through untouched. A missing,
/// unknown or expired key is registered again, and the request is retried
/// only if that produced a different key. An invalid signature is retried
/// with a fresh one. Either way a request is retried once at most. When that
/// is not enough the attestation store is cleared, so `AttestRecovery` keeps
/// trying in the background.
final class SignatureRetryInterceptor extends Interceptor {
  /// Retries through [dio], renewing [keys] through [renewal].
  factory SignatureRetryInterceptor({
    required Dio dio,
    required DeviceKeys keys,
    required DeviceKeyRenewal renewal,
    AttestStore? store,
  }) = SignatureRetryInterceptor._;

  SignatureRetryInterceptor._({
    required this._dio,
    required this._keys,
    required this._renewal,
    this._store,
  });

  static const _retried = 'powerbill.signature_retried';
  static const _invalid = 'device_signature_invalid';
  static const _keyCodes = {
    'device_signature_required',
    'device_key_unknown',
    'device_key_expired',
  };

  final Dio _dio;
  final DeviceKeys _keys;
  final DeviceKeyRenewal _renewal;
  final AttestStore? _store;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final code = _codeOf(err.response);
    if (code == null || !options.mustBeSigned) return handler.next(err);
    final retried = options.extra[_retried] == true;
    if (retried || !await _worthRetrying(code, options)) {
      _store?.clear();
      return handler.next(err);
    }
    options.extra[_retried] = true;
    try {
      handler.resolve(await _dio.fetch<Object?>(options));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  Future<bool> _worthRetrying(String code, RequestOptions options) async {
    if (code == _invalid) return true;
    await _renewal.renew();
    final renewed = (await _keys.current())?.id;
    return renewed != null &&
        renewed != options.headers[DeviceKeySigner.keyHeader];
  }

  static String? _codeOf(Response<Object?>? response) {
    if (response?.statusCode != 401) return null;
    final body = response?.data;
    if (body is! Map) return null;
    final error = body['error'];
    if (error is! Map) return null;
    final code = error['code'];
    if (code == _invalid || _keyCodes.contains(code)) return code as String;
    return null;
  }
}
