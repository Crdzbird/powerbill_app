import 'package:device_key/device_key.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('test/device_key');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final spki = Uint8List.fromList(List.generate(91, (i) => i));
  late List<MethodCall> calls;
  late Map<String, Object?> answers;

  setUp(() {
    calls = [];
    answers = {};
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return answers[call.method];
    });
  });

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('reads the current key once and keeps it', () async {
    answers['current'] = {'public_key': spki, 'expires_at': 1000};
    final keys = PlatformDeviceKeys(channel: channel);

    final first = await keys.current();
    final second = await keys.current();

    expect(first?.publicKey, spki);
    expect(first?.expiresAt, DateTime.fromMillisecondsSinceEpoch(1000));
    expect(identical(first, second), isTrue);
    expect(calls.where((c) => c.method == 'current'), hasLength(1));
  });

  test('a commit makes the next read go back to the platform', () async {
    answers['current'] = {'public_key': spki};
    answers['commit'] = true;
    final keys = PlatformDeviceKeys(channel: channel);
    await keys.current();

    final committed = await keys.commit(DateTime.utc(2027));
    await keys.current();

    expect(committed, isTrue);
    expect(calls.where((c) => c.method == 'current'), hasLength(2));
    expect(
      calls.firstWhere((c) => c.method == 'commit').arguments,
      {'expires_at': DateTime.utc(2027).millisecondsSinceEpoch},
    );
  });

  test('no key yet is asked again next time', () async {
    final keys = PlatformDeviceKeys(channel: channel);

    expect(await keys.current(), isNull);
    answers['current'] = {'public_key': spki};

    expect((await keys.current())?.publicKey, spki);
  });

  test('a pending key carries its attestation chain', () async {
    final leaf = Uint8List.fromList([1, 2]);
    answers['create'] = {
      'public_key': spki,
      'attestation_chain': [leaf],
    };
    final keys = PlatformDeviceKeys(channel: channel);
    final challenge = Uint8List.fromList([7, 7]);

    final pending = await keys.create(challenge);

    expect(pending?.publicKey, spki);
    expect(pending?.attestationChain, [leaf]);
    expect(calls.single.arguments, {'challenge': challenge});
  });

  test('a platform error reads as no key and no signature', () async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      throw PlatformException(code: 'keystore');
    });
    final keys = PlatformDeviceKeys(channel: channel);

    expect(await keys.current(), isNull);
    expect(await keys.sign(Uint8List(1)), isNull);
    expect(await keys.commit(DateTime.utc(2027)), isFalse);
  });

  test('the key id is base64url SHA-256 of the public key', () {
    final key = DeviceKey(publicKey: Uint8List(0));

    expect(key.id, '47DEQpj8HBSa-_TImW-5JCeuQeRkm5NMpJWZG3hSuFU');
  });
}
