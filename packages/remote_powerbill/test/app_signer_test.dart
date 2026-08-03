import 'dart:convert';
import 'dart:typed_data';

import 'package:ed25519_edwards/ed25519_edwards.dart' as ed;
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// The canonical string *is* the contract. The server rebuilds it from what it
/// received and compares signatures, so it cannot tell a wrong string from a
/// forged one — a mistake here surfaces as every request failing auth, with no
/// clue which of the four fields drifted.
void main() {
  final seed = Uint8List.fromList(List<int>.generate(32, (i) => i + 1));
  final pair = ed.newKeyFromSeed(seed);
  final key = base64Encode(pair.bytes);

  /// Verifies a signature against the canonical string the server would build.
  bool verifies(Map<String, String> headers, String canonical) => ed.verify(
    ed.public(pair),
    Uint8List.fromList(utf8.encode(canonical)),
    base64Decode(headers['X-App-Signature']!),
  );

  group('Ed25519AppSigner', () {
    test('signs METHOD, URI, timestamp and the body digest', () {
      final signer = Ed25519AppSigner.fromBase64(key)!;
      final headers = signer.headersFor(
        method: 'GET',
        requestUri: '/api/powerbills?date=2026-08-03',
        body: Uint8List(0),
        timestamp: 1754250000,
      );

      // sha256 of no bytes, which is what a GET signs.
      const emptyDigest =
          'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855';
      expect(
        verifies(
          headers,
          'GET\n/api/powerbills?date=2026-08-03\n1754250000\n$emptyDigest',
        ),
        isTrue,
      );
      expect(headers['X-App-Timestamp'], '1754250000');
    });

    test('a different URI makes a different signature', () {
      // The query is inside the signature, so two days are not interchangeable.
      final signer = Ed25519AppSigner.fromBase64(key)!;
      Map<String, String> sign(String uri) => signer.headersFor(
        method: 'GET',
        requestUri: uri,
        body: Uint8List(0),
        timestamp: 1754250000,
      );

      expect(
        sign('/api/powerbills?date=2026-08-03')['X-App-Signature'],
        isNot(sign('/api/powerbills?date=2026-08-04')['X-App-Signature']),
      );
    });

    test('the body is hashed, not sent', () {
      final signer = Ed25519AppSigner.fromBase64(key)!;
      final body = Uint8List.fromList(utf8.encode('{"a":1}'));
      final headers = signer.headersFor(
        method: 'POST',
        requestUri: '/api/thing',
        body: body,
        timestamp: 42,
      );

      // The real sha256 of that body, so this pins the digest rather than
      // merely observing that it changes.
      const digest =
          '015abd7f5cc57a2dd94b7590f04ad8084273905ee33ec5cebeae62276a97f862';
      expect(verifies(headers, 'POST\n/api/thing\n42\n$digest'), isTrue);

      final other = signer.headersFor(
        method: 'POST',
        requestUri: '/api/thing',
        body: Uint8List.fromList(utf8.encode('{"a":2}')),
        timestamp: 42,
      );
      expect(headers['X-App-Signature'], isNot(other['X-App-Signature']));
    });
  });

  group('fromBase64', () {
    test('a missing key means unsigned, not a crash', () {
      // A build without the key runs against an API that does not require it.
      expect(Ed25519AppSigner.fromBase64(null), isNull);
      expect(Ed25519AppSigner.fromBase64(''), isNull);
    });

    test('a malformed key means unsigned too', () {
      // Better a build-time typo degrades to unsigned than throws out of the
      // client constructor and takes the app down at launch.
      expect(Ed25519AppSigner.fromBase64('not base64 at all!!'), isNull);
      expect(Ed25519AppSigner.fromBase64(base64Encode([1, 2, 3])), isNull);
    });
  });

  test('UnsignedAppSigner sends nothing at all', () {
    expect(
      const UnsignedAppSigner().headersFor(
        method: 'GET',
        requestUri: '/api/powerbills',
        body: Uint8List(0),
        timestamp: 1,
      ),
      isEmpty,
    );
  });
}
