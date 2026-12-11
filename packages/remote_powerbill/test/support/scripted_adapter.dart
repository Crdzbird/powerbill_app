import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// A reply: an HTTP status and a JSON body.
typedef Reply = (int status, Object body);

/// An empty list envelope.
const Reply ok = (200, {'data': <Object>[], 'meta': <String, Object>{}});

/// A 401 carrying [code], as the server's signature guard sends it.
Reply rejected(String code) => (
  401,
  {
    'error': {'code': code, 'message': code},
  },
);

/// Answers each request with the next scripted reply, repeating the last one
/// once the script runs out, and keeps what every request looked like.
final class ScriptedAdapter implements HttpClientAdapter {
  /// Creates the adapter over the replies it gives, in order.
  ScriptedAdapter(this._replies);

  final List<Reply> _replies;

  /// The URI of every request, in order.
  final uris = <String>[];

  /// A copy of every request's headers, taken as it went out.
  final headers = <Map<String, dynamic>>[];

  /// Every request's body, as Dio handed it over.
  final bodies = <Object?>[];

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    uris.add(options.uri.toString());
    headers.add(Map.of(options.headers));
    bodies.add(options.data);
    final (status, body) = _replies.length > 1
        ? _replies.removeAt(0)
        : _replies.first;
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}
