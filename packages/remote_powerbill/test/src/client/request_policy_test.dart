import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// Answers each request with the next scripted step: a status and body, or a
/// transport failure of the given type.
final class _ScriptedAdapter implements HttpClientAdapter {
  _ScriptedAdapter(this.steps);

  final List<Object> steps;
  final tokens = <String?>[];

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    tokens.add(options.headers['X-Device-Timestamp'] as String?);
    final step = steps.removeAt(0);
    if (step is DioExceptionType) {
      throw DioException(requestOptions: options, type: step);
    }
    final (status, body, type) = step as (int, String, String);
    return ResponseBody.fromString(
      body,
      status,
      headers: {
        Headers.contentTypeHeader: [type],
      },
    );
  }
}

const _json = 'application/json';
const _sources = '{"data": [], "meta": {}}';

PowerbillApiClient _client(_ScriptedAdapter adapter) {
  final dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
    ..httpClientAdapter = adapter;
  return PowerbillApiClient(
    dio: dio,
    signer: const _TimestampSigner(),
    policy: const RequestPolicy(backoff: Duration.zero),
  );
}

void main() {
  test('a captive portal page comes back as an error, not a throw', () async {
    final adapter = _ScriptedAdapter([
      (200, '<html>Login</html>', 'text/html'),
    ]);

    final (error, sources) = await _client(adapter).fetchSources();

    expect(sources, isNull);
    expect(error?.code, ApiErrorCode.unknown);
  });

  test('a connection that never opened is retried, signed afresh', () async {
    final adapter = _ScriptedAdapter([
      DioExceptionType.connectionError,
      (200, _sources, _json),
    ]);

    final (error, sources) = await _client(adapter).fetchSources();

    expect(error, isNull);
    expect(sources, isNotNull);
    expect(adapter.tokens, hasLength(2));
    expect(adapter.tokens.first, isNot(adapter.tokens.last));
  });

  test('a server error is not retried', () async {
    final adapter = _ScriptedAdapter([
      (500, '{}', _json),
      (200, _sources, _json),
    ]);

    final (error, _) = await _client(adapter).fetchSources();

    expect(error?.statusCode, 500);
    expect(adapter.tokens, hasLength(1));
  });

  test('gives up after the configured attempts', () async {
    final adapter = _ScriptedAdapter([
      DioExceptionType.connectionTimeout,
      DioExceptionType.connectionTimeout,
      (200, _sources, _json),
    ]);

    final (error, _) = await _client(adapter).fetchSources();

    expect(error?.code, ApiErrorCode.network);
    expect(adapter.tokens, hasLength(2));
  });

  test('the default client waits a bounded time', () {
    final options = const RequestPolicy().options('https://example.test');

    expect(options.connectTimeout, const Duration(seconds: 10));
    expect(options.receiveTimeout, const Duration(seconds: 20));
  });
}

/// Puts the timestamp in a header, so a re-signed retry is visible.
final class _TimestampSigner implements AppSigner {
  const _TimestampSigner();

  @override
  Future<Map<String, String>> headersFor({
    required String method,
    required String requestUri,
    required Uint8List body,
    required int timestamp,
  }) async => {'X-Device-Timestamp': '$timestamp'};
}
