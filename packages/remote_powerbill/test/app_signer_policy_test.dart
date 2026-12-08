import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// Which key a build may sign with. The production key in a debug build is
/// the case that matters most: it must not sign.
void main() {
  final key = base64Encode(Uint8List(Cb1AppSigner.secretKeyLength));

  AppSigner choose(String keyId, {required bool isRelease, String? secret}) =>
      AppSignerPolicy.choose(
        key: secret ?? key,
        keyId: keyId,
        isRelease: isRelease,
      );

  test('a release build signs with the production key', () {
    expect(choose('prod', isRelease: true), isA<Cb1AppSigner>());
  });

  test('a debug build signs with a development key', () {
    expect(choose('dev', isRelease: false), isA<Cb1AppSigner>());
  });

  test('a debug build refuses the production key', () {
    expect(choose('prod', isRelease: false), isA<UnsignedAppSigner>());
  });

  test('a release build refuses a development key', () {
    expect(choose('dev', isRelease: true), isA<UnsignedAppSigner>());
  });

  test('no key, or no key id, is unsigned', () {
    expect(
      choose('dev', isRelease: false, secret: ''),
      isA<UnsignedAppSigner>(),
    );
    expect(choose('', isRelease: false), isA<UnsignedAppSigner>());
  });

  test('a malformed or short key is unsigned rather than a crash', () {
    expect(
      choose('dev', isRelease: false, secret: 'not base64!'),
      isA<UnsignedAppSigner>(),
    );
    expect(
      choose('dev', isRelease: false, secret: base64Encode(Uint8List(64))),
      isA<UnsignedAppSigner>(),
    );
  });
}
