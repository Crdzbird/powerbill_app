import 'dart:developer';

import 'package:dio/dio.dart';

extension DioExtension on Dio {
  void addLoggerInterceptor() {
    interceptors.add(
      LogInterceptor(
        logPrint: (o) => log(o.toString()),
        requestBody: true,
        responseBody: true,
      ),
    );
  }
}
