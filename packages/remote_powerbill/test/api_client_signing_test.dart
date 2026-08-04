import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// Records what it was asked to sign, so the client's wiring can be checked
/// without a key or a network.
final class _RecordingSigner implements AppSigner {
  final calls = <({String method, String uri, int timestamp})>[];
  final bodies = <Uint8List>[];

  @override
  Map<String, String> headersFor({
    required String method,
    required String requestUri,
    required Uint8List body,
    required int timestamp,
  }) {
    calls.add((method: method, uri: requestUri, timestamp: timestamp));
    bodies.add(body);
    return {
      'X-App-Signature': 'sig-$timestamp',
      'X-App-Timestamp': '$timestamp',
    };
  }
}

void main() {
  late Dio dio;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'https://example.test'));
  });

  test('signs the path and query actually sent', () async {
    final signer = _RecordingSigner();
    final client = PowerbillApiClient(dio: dio, signer: signer);
    dio.httpClientAdapter = _StubAdapter();

    await client.fetchPowerbillsByLocalDate('2026-08-03');

    expect(signer.calls, isNotEmpty);
    expect(signer.calls.single.method, 'GET');
    expect(
      signer.calls.single.uri,
      contains('/api/powerbills'),
      reason: 'the signature must cover the URI the server receives',
    );
    expect(signer.calls.single.uri, contains('2026-08-03'));
  });

  test('two calls in the same second get different timestamps', () async {
    // Identical requests inside one wall-clock second would sign the same
    // canonical string, and the server cannot tell that from a replay.
    final signer = _RecordingSigner();
    final frozen = DateTime.fromMillisecondsSinceEpoch(1754250000000);
    final client = PowerbillApiClient(
      dio: dio,
      signer: signer,
      clock: () => frozen,
    );
    dio.httpClientAdapter = _StubAdapter();

    await client.fetchPowerbillsByLocalDate('2026-08-03');
    await client.fetchPowerbillsByLocalDate('2026-08-03');

    expect(signer.calls.length, 2);
    expect(
      signer.calls[1].timestamp,
      greaterThan(signer.calls[0].timestamp),
      reason: 'a retry inside one second would be rejected as a replay',
    );
  });

  test('a POST signs the exact bytes it sends', () async {
    // The signature covers the body on the wire. If Dio re-encoded the map
    // with different key order or spacing, the digest would describe a body
    // the server never received and every POST would fail as a forgery.
    final signer = _RecordingSigner();
    final client = PowerbillApiClient(dio: dio, signer: signer);
    final adapter = _CapturingAdapter();
    dio.httpClientAdapter = adapter;

    await client.subscribe(deviceToken: 'abc', topics: const {});

    expect(signer.calls.single.method, 'POST');
    expect(
      signer.bodies.single,
      utf8.encode(adapter.lastBody!),
      reason: 'signed bytes and sent bytes must be the same bytes',
    );
  });

  test('the attest token rides along once there is one', () async {
    // The interceptor that attaches it was never installed anywhere, so this
    // pins that it is — a header nobody adds is a header that never ships.
    final store = AttestStore()
      ..save(const AttestToken(token: 'tok', expiresIn: Duration(minutes: 5)));
    final client = PowerbillApiClient(
      dio: dio,
      signer: _RecordingSigner(),
      attestStore: store,
    );
    final adapter = _CapturingAdapter();
    dio.httpClientAdapter = adapter;

    await client.fetchPowerbillsByLocalDate('2026-08-04');

    expect(adapter.lastHeaders?['X-Attest-Token'], 'tok');
  });

  test('and is absent when there is not', () async {
    final client = PowerbillApiClient(dio: dio, signer: _RecordingSigner());
    final adapter = _CapturingAdapter();
    dio.httpClientAdapter = adapter;

    await client.fetchPowerbillsByLocalDate('2026-08-04');

    expect(adapter.lastHeaders?.containsKey('X-Attest-Token'), isFalse);
  });
}


/// Answers every request with an empty envelope; the assertions are about what
/// was signed on the way out, not what came back.
final class _StubAdapter implements HttpClientAdapter {
  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    '{"data": [], "meta": {}}',
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}

/// Keeps the body Dio actually transmitted, so it can be compared with what
/// was signed.
final class _CapturingAdapter implements HttpClientAdapter {
  String? lastBody;
  Map<String, dynamic>? lastHeaders;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastBody = options.data as String?;
    lastHeaders = options.headers;
    return ResponseBody.fromString(
      '{"data": {"device_token": "abc", "topics": []}, "meta": {}}',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}
