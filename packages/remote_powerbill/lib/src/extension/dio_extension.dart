import 'dart:developer';

import 'package:dart_envs/dart_envs.dart';
import 'package:dio/dio.dart';

extension DioExtension on Dio {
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
