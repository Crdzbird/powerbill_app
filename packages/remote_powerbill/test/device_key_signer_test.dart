import 'dart:convert';
import 'dart:typed_data';

import 'package:device_key/device_key.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

import 'support/fake_device_keys.dart';

void main() {
  final body = Uint8List.fromList(utf8.encode('{"a":1}'));

  Future<Map<String, String>> sign(DeviceKeys keys) =>
      DeviceKeySigner(keys: keys).headersFor(
        method: 'POST',
        requestUri: '/api/x?b=2&a=1',
        body: body,
        timestamp: 1765280000,
      );

  test('signs the request message with the current key', () async {
    final keys = FakeDeviceKeys(
      current: DeviceKey(publicKey: FakeDeviceKeys.spki),
    );

    final headers = await sign(keys);

    expect(
      headers[DeviceKeySigner.keyHeader],
      DeviceKey.idOf(FakeDeviceKeys.spki),
    );
    expect(headers[DeviceKeySigner.timestampHeader], '1765280000');
    expect(headers[DeviceKeySigner.signatureHeader], 'MAH_');
    expect(
      utf8.decode(keys.signed.single),
      'powerbill-request-v1\nPOST\n/api/x?b=2&a=1\n1765280000\n'
      '015abd7f5cc57a2dd94b7590f04ad8084273905ee33ec5cebeae62276a97f862',
    );
  });

  test('sends nothing before a key is registered', () async {
    expect(await sign(FakeDeviceKeys()), isEmpty);
  });

  test('the binding is SHA-256 over domain, zero, challenge and key', () {
    final bound = DeviceKeyBinding.bound(
      Uint8List.fromList([1, 2]),
      Uint8List.fromList([3]),
    );

    expect(base64Encode(bound), '+3Q74zRqqmOL22FkVIQti1OGl125io/06/okCGEbueI=');
  });
}
