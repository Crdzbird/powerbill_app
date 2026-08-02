import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:remote_powerbill/src/models/response_meta.dart';

/// Every PowerBill collection and single resource is wrapped in `{data, meta}`.
///
/// ```json
/// { "data": [ ... ], "meta": { "timezone": "Europe/Madrid", "count": 24 } }
/// ```
///
/// The previous backend served a bare top-level array, so the old
/// `Powerbill.fromJsonList(result.data)` call throws against this API.
final class ApiEnvelope<T> extends Equatable {
  const ApiEnvelope({required this.data, required this.meta});

  /// The decoded payload — a list for collections, an object for single
  /// resources.
  final T data;

  /// The `meta` block. Carries the row count and, importantly, the `source`.
  final ResponseMeta meta;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [data, meta];
}

/// Decoding helpers for the `{data, meta}` envelope.
///
/// [decodeList] and [decodeObject] both return `null` when the body is not a
/// usable envelope, so callers can turn that into an `ApiError.malformed`
/// rather than letting a cast blow up in the widget tree.
abstract final class ApiEnvelopeDecoder {
  /// Normalises a Dio body into a `Map`.
  ///
  /// Dio hands back a decoded `Map` when the server sets a JSON content type,
  /// and a raw `String` when it does not, so both are accepted.
  static Map<String, dynamic>? asMap(dynamic body) {
    if (body is Map<String, dynamic>) return body;
    if (body is Map) return Map<String, dynamic>.from(body);
    if (body is String && body.isNotEmpty) {
      final decoded = json.decode(body);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    }
    return null;
  }

  /// Unwraps an envelope whose `data` is a JSON array.
  ///
  /// [itemBuilder] is applied to each element.
  static ApiEnvelope<List<T>>? decodeList<T>(
    dynamic body,
    T Function(Map<String, dynamic> item) itemBuilder,
  ) {
    final map = asMap(body);
    if (map == null) return null;
    final data = map['data'];
    if (data is! List) return null;
    return ApiEnvelope<List<T>>(
      data: data
          .whereType<Map<dynamic, dynamic>>()
          .map((item) => itemBuilder(Map<String, dynamic>.from(item)))
          .toList(),
      meta: ResponseMeta.fromMap(asMap(map['meta'])),
    );
  }

  /// Unwraps an envelope whose `data` is a single JSON object.
  static ApiEnvelope<T>? decodeObject<T>(
    dynamic body,
    T Function(Map<String, dynamic> item) itemBuilder,
  ) {
    final map = asMap(body);
    if (map == null) return null;
    final data = asMap(map['data']);
    if (data == null) return null;
    return ApiEnvelope<T>(
      data: itemBuilder(data),
      meta: ResponseMeta.fromMap(asMap(map['meta'])),
    );
  }
}
