import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

/// The machine-readable error codes the PowerBill API emits.
///
/// Always switch on this, never on [ApiError.message] — the message is written
/// for humans and the backend may reword it at any time.
enum ApiErrorCode {
  /// A malformed query. The API answers `400`.
  ///
  /// Most commonly a `start`/`end` without an explicit UTC offset, or an
  /// unknown `source` / `resolution` value. This is a *user* error: show it,
  /// do not retry it.
  invalidRequest('invalid_request'),

  /// An unknown id, source code or device token. The API answers `404`.
  ///
  /// `/api/prices/current` also answers `404` when no interval covers this
  /// instant, which simply means nothing has been ingested yet.
  notFound('not_found'),

  /// Every upstream price source failed. The API answers `503`.
  upstreamUnavailable('upstream_unavailable'),

  /// The API failed on its own. The API answers `500`.
  internalError('internal_error'),

  /// The request never reached the API (offline, DNS, TLS, timeout).
  ///
  /// Client-side only — the backend never sends this code.
  network('network'),

  /// A response that did not carry a recognisable `error.code`.
  unknown('unknown');

  const ApiErrorCode(this.wire);

  /// The literal string the API puts in `error.code`.
  final String wire;

  /// Maps the wire string onto a code, falling back to [unknown].
  static ApiErrorCode fromWire(String? wire) {
    for (final code in values) {
      if (code.wire == wire) return code;
    }
    return ApiErrorCode.unknown;
  }

  /// Whether retrying the identical request could plausibly succeed.
  ///
  /// [invalidRequest] and [notFound] are excluded on purpose: the request has
  /// to change first, so an automatic retry would just burn battery.
  bool get isRetryable =>
      this == ApiErrorCode.network ||
      this == ApiErrorCode.upstreamUnavailable ||
      this == ApiErrorCode.internalError;
}

/// A single error returned by the PowerBill API.
///
/// The API shape is `{"error": {"code": "...", "message": "..."}}`. The old
/// backend sent `{"errors": "some string"}`; that shape is gone.
final class ApiError extends Equatable {
  const ApiError({
    required this.code,
    required this.message,
    this.statusCode,
  });

  /// Builds an [ApiError] from a [DioException].
  ///
  /// Prefers the body's `error.code`. When the body is missing or is not the
  /// documented shape (a proxy 502 page, a timeout, an offline device) the
  /// code is inferred from the transport and the HTTP status instead.
  factory ApiError.fromDioException(DioException exception) {
    final response = exception.response;
    final status = response?.statusCode;
    final data = response?.data;

    if (data is Map) {
      final error = data['error'];
      if (error is Map) {
        return ApiError(
          code: ApiErrorCode.fromWire(error['code'] as String?),
          message:
              error['message'] as String? ??
              exception.message ??
              'Request failed',
          statusCode: status,
        );
      }
    }

    return ApiError(
      code: _codeFor(exception, status),
      message: exception.message ?? 'Request failed',
      statusCode: status,
    );
  }

  /// A response that was reached successfully but could not be decoded.
  const ApiError.malformed(this.message)
    : code = ApiErrorCode.unknown,
      statusCode = null;

  /// The machine-readable code. Branch on this.
  final ApiErrorCode code;

  /// The human-readable message. Log it, or show it as a last resort — never
  /// branch on it.
  final String message;

  /// The HTTP status, when the request got far enough to have one.
  final int? statusCode;

  /// Whether this is the caller's fault rather than a transient failure.
  ///
  /// The UI should present these as "that request was not valid" rather than
  /// as a crash or a generic "something went wrong, try again".
  bool get isUserError =>
      code == ApiErrorCode.invalidRequest || code == ApiErrorCode.notFound;

  /// Whether retrying makes sense. See [ApiErrorCode.isRetryable].
  bool get isRetryable => code.isRetryable;

  static ApiErrorCode _codeFor(DioException exception, int? status) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.connectionError:
        return ApiErrorCode.network;
      case DioExceptionType.cancel:
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
      case DioExceptionType.badResponse:
        break;
    }
    return switch (status) {
      400 => ApiErrorCode.invalidRequest,
      404 => ApiErrorCode.notFound,
      503 => ApiErrorCode.upstreamUnavailable,
      500 => ApiErrorCode.internalError,
      _ => ApiErrorCode.unknown,
    };
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [code, message, statusCode];
}
