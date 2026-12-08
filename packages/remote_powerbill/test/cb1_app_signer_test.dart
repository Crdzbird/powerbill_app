import 'dart:convert';
import 'dart:typed_data';

import 'package:cipherbird/cipherbird.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import 'support/test_engine.dart';

/// The implicit assertion is the contract. The server rebuilds it from the
/// request and verifies the token against it, so it cannot tell a drifted
/// field from a forgery: a mistake here is every request failing, with no
/// clue which field moved.
void main() {
  final engine = testEngine();
  final skip = engine == null ? 'no CipherBird engine on this host' : null;

  group('Cb1AppSigner', skip: skip, () {
    late Uint8List publicKey;
    late Cb1AppSigner signer;

    setUpAll(() {
      final pair = engine!.hybridSigKeygen();
      publicKey = pair.publicKey;
      signer = Cb1AppSigner(
        secretKey: pair.secretKey,
        keyId: 'dev',
        engine: engine,
      );
    });

    Uint8List open(Map<String, String> headers, String implicit) =>
        engine!.cb1PublicVerify(
          headers[Cb1AppSigner.tokenHeader]!,
          publicKey,
          expectedFooter: utf8.encode('{"kid":"dev"}'),
          implicit: utf8.encode(implicit),
        );

    test('binds METHOD, URI, timestamp and the body digest', () {
      final headers = signer.headersFor(
        method: 'GET',
        requestUri: '/api/powerbills?date=2026-08-03',
        body: Uint8List(0),
        timestamp: 1754250000,
      );
      const emptyDigest =
          'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';
      final message = open(
        headers,
        'GET\n/api/powerbills?date=2026-08-03\n1754250000\n$emptyDigest',
      );
      expect(utf8.decode(message), '{"ts":1754250000}');
      expect(headers[Cb1AppSigner.timestampHeader], '1754250000');
      expect(headers[Cb1AppSigner.tokenHeader], startsWith('cb1.public.'));
    });

    test('a token made for one request fails on another', () {
      final headers = signer.headersFor(
        method: 'GET',
        requestUri: '/api/powerbills?date=2026-08-03',
        body: Uint8List(0),
        timestamp: 1754250000,
      );
      final other = Cb1AppSigner.canonical(
        method: 'GET',
        requestUri: '/api/powerbills?date=2026-08-04',
        timestamp: 1754250000,
        body: Uint8List(0),
      );
      expect(() => open(headers, other), throwsA(isA<TokenException>()));
    });

    test('a POST covers the exact bytes sent', () {
      final body = Uint8List.fromList(utf8.encode('{"a":1}'));
      final headers = signer.headersFor(
        method: 'POST',
        requestUri: '/api/alerts',
        body: body,
        timestamp: 1754250001,
      );
      String implicit(String sent) => Cb1AppSigner.canonical(
        method: 'POST',
        requestUri: '/api/alerts',
        timestamp: 1754250001,
        body: Uint8List.fromList(utf8.encode(sent)),
      );
      expect(open(headers, implicit('{"a":1}')), isNotEmpty);
      expect(
        () => open(headers, implicit('{"a": 1}')),
        throwsA(isA<TokenException>()),
      );
    });
  });
}
