import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// The OneSignal user id is a bearer credential on this API: nothing binds a
/// subscription to whoever created it, so anyone holding the id can read,
/// change or delete those settings. Cloud Run logs full request URLs, so a
/// path segment wrote it to the request log. A header does not.
///
/// This buys exposure, not authorization — which is exactly why the id must
/// not reappear in a path, a query string or a log.
final class _Capturing implements HttpClientAdapter {
  final requests = <RequestOptions>[];

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      '{"data": {"device_token": "abc", "topics": []}, "meta": {}}',
      options.method == 'DELETE' ? 204 : 200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

void main() {
  late Dio dio;
  late _Capturing adapter;
  late PowerbillApiClient client;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://example.test'));
    adapter = _Capturing();
    dio.httpClientAdapter = adapter;
    client = PowerbillApiClient(dio: dio);
  });

  test('the read sends the header and an id-free path', () async {
    await client.fetchSubscription('device-abc');

    final request = adapter.requests.single;
    expect(request.headers['X-Device-Token'], 'device-abc');
    // Asserted exactly, so a reintroduced interpolation fails here.
    expect(request.path, '/api/subscriptions');
    expect(request.uri.toString(), isNot(contains('device-abc')));
  });

  test('the delete does the same', () async {
    await client.unsubscribe('device-abc');

    final request = adapter.requests.single;
    expect(request.method, 'DELETE');
    expect(request.headers['X-Device-Token'], 'device-abc');
    expect(request.path, '/api/subscriptions');
    expect(request.uri.toString(), isNot(contains('device-abc')));
  });

  test('the write is unchanged and still carries the id in the body', () async {
    // Bodies were never in the request log, so POST had nothing to fix.
    await client.subscribe(deviceToken: 'device-abc', topics: const {});

    final request = adapter.requests.single;
    expect(request.path, '/api/subscriptions');
    expect(request.headers.containsKey('X-Device-Token'), isFalse);
    expect(
      (jsonDecode(request.data as String) as Map)['device_token'],
      'device-abc',
    );
  });

  test('no other route carries the header', () async {
    // Attached per call, never by an interceptor: a global header would leak
    // the id onto every request to every route.
    await client.fetchPowerbillsByLocalDate('2026-08-05');
    await client.fetchSources();
    await client.health();

    for (final request in adapter.requests) {
      expect(
        request.headers.containsKey('X-Device-Token'),
        isFalse,
        reason: request.path,
      );
    }
  });

  test('a 429 surfaces as an error without retrying', () async {
    // The read allows 60 a minute and the writes 20, both far above any real
    // interaction — so a 429 means a retry loop, which is a bug to fix rather
    // than a condition to retry through.
    dio.httpClientAdapter = _RateLimited();

    final (error, envelope) = await client.fetchSubscription('device-abc');

    expect(error, isNotNull);
    expect(envelope, isNull);
  });
}

/// Answers 429 and counts how many times it was asked.
final class _RateLimited implements HttpClientAdapter {
  int calls = 0;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    calls++;
    expect(calls, 1, reason: 'a 429 must not be retried on the spot');
    return ResponseBody.fromString(
      '{"error": {"code": "rate_limited"}}',
      429,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        'retry-after': ['30'],
      },
    );
  }
}
