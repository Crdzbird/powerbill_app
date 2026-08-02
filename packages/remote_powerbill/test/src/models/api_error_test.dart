import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

DioException _exception({
  int? status,
  Object? data,
  DioExceptionType type = DioExceptionType.badResponse,
}) {
  final options = RequestOptions(path: '/api/powerbills');
  return DioException(
    requestOptions: options,
    type: type,
    message: 'boom',
    response: status == null
        ? null
        : Response<Object?>(
            requestOptions: options,
            statusCode: status,
            data: data,
          ),
  );
}

void main() {
  group('ApiError.fromDioException', () {
    test('reads the new {error: {code, message}} shape', () {
      final error = ApiError.fromDioException(
        _exception(
          status: 400,
          data: const {
            'error': {
              'code': 'invalid_request',
              'message': 'start must include a UTC offset',
            },
          },
        ),
      );

      expect(error.code, ApiErrorCode.invalidRequest);
      expect(error.message, 'start must include a UTC offset');
      expect(error.statusCode, 400);
    });

    test('a 400 is a user error, not something to retry', () {
      final error = ApiError.fromDioException(
        _exception(
          status: 400,
          data: const {
            'error': {'code': 'invalid_request', 'message': 'bad date'},
          },
        ),
      );

      // A malformed query used to come back as a 500. It is now a 400 and
      // must be surfaced as a user error rather than crashing or retrying.
      expect(error.isUserError, isTrue);
      expect(error.isRetryable, isFalse);
    });

    test('404 maps to notFound', () {
      final error = ApiError.fromDioException(
        _exception(
          status: 404,
          data: const {
            'error': {'code': 'not_found', 'message': 'no interval covers now'},
          },
        ),
      );

      expect(error.code, ApiErrorCode.notFound);
      expect(error.isUserError, isTrue);
    });

    test('503 maps to upstreamUnavailable and is retryable', () {
      final error = ApiError.fromDioException(
        _exception(
          status: 503,
          data: const {
            'error': {
              'code': 'upstream_unavailable',
              'message': 'every source failed',
            },
          },
        ),
      );

      expect(error.code, ApiErrorCode.upstreamUnavailable);
      expect(error.isRetryable, isTrue);
      expect(error.isUserError, isFalse);
    });

    test('an unknown code degrades to unknown rather than throwing', () {
      final error = ApiError.fromDioException(
        _exception(
          status: 418,
          data: const {
            'error': {'code': 'brand_new_code', 'message': 'hi'},
          },
        ),
      );

      expect(error.code, ApiErrorCode.unknown);
      expect(error.message, 'hi');
    });

    test('the OLD {errors: "string"} shape no longer parses as a code', () {
      final error = ApiError.fromDioException(
        _exception(status: 500, data: const {'errors': 'something broke'}),
      );

      // Falls back to the status code rather than mistaking the legacy body
      // for the current shape.
      expect(error.code, ApiErrorCode.internalError);
    });

    test('a transport failure with no response maps to network', () {
      final error = ApiError.fromDioException(
        _exception(type: DioExceptionType.connectionError),
      );

      expect(error.code, ApiErrorCode.network);
      expect(error.isRetryable, isTrue);
      expect(error.statusCode, isNull);
    });

    test('a timeout maps to network', () {
      final error = ApiError.fromDioException(
        _exception(type: DioExceptionType.receiveTimeout),
      );
      expect(error.code, ApiErrorCode.network);
    });

    test('an HTML error page does not crash the decode', () {
      final error = ApiError.fromDioException(
        _exception(status: 502, data: '<html>502 Bad Gateway</html>'),
      );

      expect(error.code, ApiErrorCode.unknown);
      expect(error.statusCode, 502);
    });
  });

  group('ApiErrorCode.fromWire', () {
    test('maps every documented code', () {
      expect(
        ApiErrorCode.fromWire('invalid_request'),
        ApiErrorCode.invalidRequest,
      );
      expect(ApiErrorCode.fromWire('not_found'), ApiErrorCode.notFound);
      expect(
        ApiErrorCode.fromWire('upstream_unavailable'),
        ApiErrorCode.upstreamUnavailable,
      );
      expect(
        ApiErrorCode.fromWire('internal_error'),
        ApiErrorCode.internalError,
      );
    });

    test('null and unknown strings fall back to unknown', () {
      expect(ApiErrorCode.fromWire(null), ApiErrorCode.unknown);
      expect(ApiErrorCode.fromWire('nope'), ApiErrorCode.unknown);
    });
  });
}
