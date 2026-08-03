import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// Records what it was asked to sign, so the client's wiring can be checked
/// without a key or a network.
final class _RecordingSigner implements AppSigner {
  final calls = <({String method, String uri, int timestamp})>[];

  @override
  Map<String, String> headersFor({
    required String method,
    required String requestUri,
    required Uint8List body,
    required int timestamp,
  }) {
    calls.add((method: method, uri: requestUri, timestamp: timestamp));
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
