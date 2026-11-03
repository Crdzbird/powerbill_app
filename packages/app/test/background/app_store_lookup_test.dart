@TestOn('vm')
library;

import 'package:app/background/app_store_lookup.dart';
import 'package:flutter_test/flutter_test.dart';

String _body(String version) =>
    '{"resultCount":1,"results":[{"version":"$version"}]}';

void main() {
  group('asking the App Store what it serves', () {
    test('offers the release when it is newer than this build', () async {
      final lookup = AppStoreLookup(
        appStoreId: '123',
        installed: '1.2.3',
        read: (_) async => _body('1.3.0'),
      );

      final release = await lookup.newerRelease();

      expect(release?.id, '1.3.0');
      expect(release?.name, '1.3.0', reason: 'iOS knows what to call it');
    });

    test('offers nothing when the store is serving this build', () async {
      final lookup = AppStoreLookup(
        appStoreId: '123',
        installed: '1.3.0',
        read: (_) async => _body('1.3.0'),
      );

      expect(await lookup.newerRelease(), isNull);
    });

    test('offers nothing when this build is ahead of the store', () async {
      final lookup = AppStoreLookup(
        appStoreId: '123',
        installed: '1.4.0',
        read: (_) async => _body('1.3.0'),
      );

      expect(await lookup.newerRelease(), isNull);
    });

    test('asks nobody when the build carries no store id', () async {
      var asked = false;
      final lookup = AppStoreLookup(
        appStoreId: '',
        installed: '1.2.3',
        read: (_) async {
          asked = true;
          return _body('9.9.9');
        },
      );

      expect(await lookup.newerRelease(), isNull);
      expect(asked, isFalse, reason: 'there is nowhere to send anyone');
    });

    test('an id the store does not know produces no offer', () async {
      final lookup = AppStoreLookup(
        appStoreId: '123',
        installed: '1.2.3',
        read: (_) async => '{"resultCount":0,"results":[]}',
      );

      expect(await lookup.newerRelease(), isNull);
    });

    test('a failed request or a broken answer stays quiet', () async {
      for (final body in [null, '', 'not json', '{"results":[{}]}', '[]']) {
        final lookup = AppStoreLookup(
          appStoreId: '123',
          installed: '1.2.3',
          read: (_) async => body,
        );

        expect(await lookup.newerRelease(), isNull, reason: 'body: $body');
      }
    });

    test('the lookup goes to the store, by id', () async {
      late Uri asked;
      final lookup = AppStoreLookup(
        appStoreId: '456',
        installed: '1.2.3',
        read: (uri) async {
          asked = uri;
          return _body('1.2.3');
        },
      );

      await lookup.newerRelease();

      expect(asked.host, 'itunes.apple.com');
      expect(asked.queryParameters['id'], '456');
    });
  });
}
