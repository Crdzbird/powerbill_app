import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// Moving the id out of the URL achieves nothing if the client then prints it.
/// It used to reach the log three ways: the URL, the header, and the POST body.
void main() {
  test('the header is redacted', () {
    expect(
      redactDeviceTokenForLog('X-Device-Token: 9f3c-abc-123'),
      'X-Device-Token: <redacted>',
    );
  });

  test('the body field is redacted', () {
    expect(
      redactDeviceTokenForLog('{"device_token":"9f3c-abc-123","topics":[]}'),
      '{"device_token":"<redacted>","topics":[]}',
    );
  });

  test('a legacy path is redacted too', () {
    // The old shape is gone from this client, but a log line could still come
    // from a cached build or a server redirect.
    expect(
      redactDeviceTokenForLog('GET /api/subscriptions/9f3c-abc-123'),
      'GET /api/subscriptions/<redacted>',
    );
  });

  test('nothing else is touched', () {
    const line = 'GET /api/powerbills?date=2026-08-05 200';
    expect(redactDeviceTokenForLog(line), line);
  });
}
