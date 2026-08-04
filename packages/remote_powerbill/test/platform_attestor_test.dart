import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// The native halves cannot run here — App Attest refuses on the Simulator and
/// Play Integrity needs a Play-signed build — so what is testable is the
/// contract between Dart and them, and that every way of saying "cannot prove"
/// arrives as null rather than as a thrown price fetch.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('test/attest');
  const attestor = PlatformAttestor(channel: channel);
  final challenge = Uint8List.fromList([1, 2, 3]);

  void answer(Future<Object?>? Function(MethodCall call) handler) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, handler);
  }

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('an App Attest attestation is marked as one', () async {
    // The first proof for a key registers it; every later one only proves
    // possession. The server cannot treat them alike, so the flag has to
    // survive the channel.
    answer(
      (_) async => {
        'platform': 'ios',
        'key_id': 'k',
        'assertion': 'blob',
        'is_attestation': true,
      },
    );

    final proof = await attestor.proof(challenge);

    expect(proof!.platform, 'ios');
    expect(proof.keyId, 'k');
    expect(proof.isAttestation, isTrue);
  });

  test('a later assertion is not', () async {
    answer(
      (_) async => {
        'platform': 'ios',
        'key_id': 'k',
        'assertion': 'blob',
        'is_attestation': false,
      },
    );

    expect((await attestor.proof(challenge))!.isAttestation, isFalse);
  });

  test('a Play Integrity token comes through', () async {
    answer(
      (_) async => {'platform': 'android', 'integrity_token': 'tok'},
    );

    final proof = await attestor.proof(challenge);

    expect(proof!.integrityToken, 'tok');
    expect(proof.keyId, isNull);
  });

  test('the challenge bytes are what gets sent', () async {
    // Not the challenge id — the server's own note is that the id is a lookup
    // key and the value is the thing being proved.
    Object? sent;
    answer((call) async {
      sent = (call.arguments as Map)['challenge'];
      return null;
    });

    await attestor.proof(challenge);

    expect(sent, challenge);
  });

  group('cannot prove', () {
    test('null from the platform is not an error', () async {
      // Simulator, emulator, old OS, sideloaded build, no Play Services.
      answer((_) async => null);
      expect(await attestor.proof(challenge), isNull);
    });

    test('a platform exception is not either', () async {
      answer((_) async => throw PlatformException(code: 'boom'));
      expect(await attestor.proof(challenge), isNull);
    });

    test('no native half registered is not either', () async {
      // A unit test, or a platform with no implementation at all.
      expect(await attestor.proof(challenge), isNull);
    });

    test('a response missing its platform is discarded', () async {
      // Nothing useful can be sent to verify without knowing which platform
      // proved it.
      answer((_) async => {'key_id': 'k'});
      expect(await attestor.proof(challenge), isNull);
    });
  });
}
