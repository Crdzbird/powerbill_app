import 'dart:developer';

import 'package:dart_envs/dart_envs.dart';
import 'package:dio/dio.dart';

extension DioExtension on Dio {
  /// Logs traffic in debug builds.
  void addLoggerInterceptor() {
    if (!DartEnvs().debug) return;
    interceptors.add(
      LogInterceptor(
        logPrint: (o) => log(o.toString()),
        requestBody: true,
        responseBody: true,
      ),
    );
  }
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
