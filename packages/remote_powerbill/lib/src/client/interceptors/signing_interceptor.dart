import 'dart:convert';
import 'dart:typed_data';

import 'package:device_key/device_key.dart';
import 'package:dio/dio.dart';
import 'package:remote_powerbill/src/client/attest/device_key_renewal.dart';
import 'package:remote_powerbill/src/client/interceptors/signed_route.dart';
import 'package:remote_powerbill/src/client/signing/app_signer.dart';
import 'package:remote_powerbill/src/client/signing/device_key_signer.dart';
import 'package:remote_powerbill/src/client/signing/signature_clock.dart';

/// Signs every request to an endpoint the server guards, and nothing else.
///
/// The signature covers the method, the path and query exactly as sent, a
/// timestamp and a digest of the body, so it is made here from the final
/// [RequestOptions] rather than by each call. A retry passes through again
/// and is signed afresh. A key whose registration has ended is renewed first,
/// because the server would only turn it down.
final class SigningInterceptor extends Interceptor {
  /// Signs with [signer] over [keys], renewing through [renewal].
  factory SigningInterceptor({
    required AppSigner signer,
    required DeviceKeys keys,
    required DeviceKeyRenewal renewal,
    DateTime Function()? clock,
  }) = SigningInterceptor._;

  SigningInterceptor._({
    required this._signer,
    required this._keys,
    required this._renewal,
    DateTime Function()? clock,
  }) : _now = clock ?? DateTime.now,
       _timestamps = SignatureClock(now: clock);

  static const Set<String> _deviceHeaders = {
    DeviceKeySigner.keyHeader,
    DeviceKeySigner.timestampHeader,
    DeviceKeySigner.signatureHeader,
  };

  final AppSigner _signer;
  final DeviceKeys _keys;
  final DeviceKeyRenewal _renewal;
  final DateTime Function() _now;
  final SignatureClock _timestamps;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers.removeWhere(
      (name, _) => _deviceHeaders.any(
        (header) => header.toLowerCase() == name.toLowerCase(),
      ),
    );
    if (!options.mustBeSigned) return handler.next(options);
    await _renewIfEnded();
    final headers = await _signer.headersFor(
      method: options.method,
      requestUri: options.wireUri,
      body: _bodyOf(options),
      timestamp: _timestamps.next(),
    );
    options.headers.addAll(headers);
    handler.next(options);
  }

  Future<void> _renewIfEnded() async {
    final expiry = (await _keys.current())?.expiresAt;
    if (expiry == null || expiry.isAfter(_now())) return;
    await _renewal.renew();
  }

  /// The bytes that go on the wire. A map is encoded here, once, and sent as
  /// that string, so the digest describes exactly what the server receives.
  static Uint8List _bodyOf(RequestOptions options) {
    final data = options.data;
    if (data == null) return Uint8List(0);
    if (data is String) return Uint8List.fromList(utf8.encode(data));
    if (data is List<int>) return Uint8List.fromList(data);
    final encoded = jsonEncode(data);
    options
      ..data = encoded
      ..contentType ??= Headers.jsonContentType;
    return Uint8List.fromList(utf8.encode(encoded));
  }
}
