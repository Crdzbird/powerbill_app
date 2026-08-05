import 'dart:developer';

import 'package:dart_envs/dart_envs.dart';
import 'package:dio/dio.dart';

extension DioExtension on Dio {
  /// Logs traffic in debug builds, with the device id redacted.
  ///
  /// `LogInterceptor` prints headers and bodies verbatim, which would have
  /// written the OneSignal user id to the log three ways: in the URL, in the
  /// `X-Device-Token` header, and in the POST body. That id is a bearer
  /// credential on this API — whoever holds it can read, change or delete
  /// those notification settings — so moving it out of the URL and then
  /// logging it as a header would have achieved nothing.
  ///
  /// Redacted rather than turned off. A log that hides the request is not much
  /// of a log, and the id is the only thing here worth hiding.
  void addLoggerInterceptor() {
    if (!DartEnvs().debug) return;
    interceptors.add(
      LogInterceptor(
        logPrint: (o) => log(redactDeviceTokenForLog(o.toString())),
        requestBody: true,
        responseBody: true,
      ),
    );
  }
}

/// Every spelling the device id travels under, header and JSON alike.
final _deviceTokenPatterns = [
  RegExp(r'(X-Device-Token:\s*)(\S+)', caseSensitive: false),
  RegExp(r'("device_token"\s*:\s*")([^"]*)(")'),
  RegExp(r'(/api/subscriptions/)([^\s/?]+)'),
];

/// Strips the device id from a log line.
///
/// Exposed so it can be tested directly: the redaction is the only thing
/// standing between a debug build and a bearer credential in its log.
String redactDeviceTokenForLog(String line) {
  var out = line;
  for (final pattern in _deviceTokenPatterns) {
    out = out.replaceAllMapped(pattern, (m) {
      final tail = m.groupCount >= 3 ? m.group(3)! : '';
      return '${m.group(1)}<redacted>$tail';
    });
  }
  return out;
}

extension DioResponseExtension on Response<Object?> {
  /// How big the body was on the wire, or 0 when the server did not say.
  ///
  /// Used to decide whether turning the body into models is worth an isolate.
  /// Unknown reads as "small", so an absent header keeps the work inline —
  /// the conservative direction, since an unnecessary hop costs more than it
  /// saves. A gzipped body reports its compressed size, which under-reports
  /// the parse cost; that errs the same way.
  int get payloadSize =>
      int.tryParse(headers.value(Headers.contentLengthHeader) ?? '') ?? 0;
}
