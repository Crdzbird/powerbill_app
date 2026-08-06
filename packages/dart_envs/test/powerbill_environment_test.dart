import 'package:dart_envs/dart_envs.dart';
import 'package:flutter_test/flutter_test.dart';

/// Staging accepts the development AAGUID that production refuses, so it
/// trusts a class of build that production does not. A release build pointed
/// at it would attest against a server accepting proofs from builds nobody
/// installs — and nothing would look broken, which is why this is a test and
/// not a checklist item.
void main() {
  // Stand-ins, not the real hosts. The URLs are build inputs now, so a test
  // asserting against production's actual hostname would be testing the
  // release script rather than this function.
  const productionBaseUrl = 'https://production.test';
  const stagingBaseUrl = 'https://staging.test';

  String url({
    required bool isRelease,
    required String requested,
    String localUrl = '',
    String productionUrl = productionBaseUrl,
    String stagingUrl = stagingBaseUrl,
  }) => resolveBaseUrl(
    isRelease: isRelease,
    requested: requested,
    localUrl: localUrl,
    productionUrl: productionUrl,
    stagingUrl: stagingUrl,
  );

  group('release', () {
    test('resolves to production whatever it was asked for', () {
      // The release path must not read the value at all. Exhaustive over
      // every spelling anyone could plausibly pass, including the one that
      // works in debug.
      for (final requested in [
        'staging',
        'STAGING',
        ' staging ',
        'local',
        'production',
        'prod',
        'dev',
        'stagin',
        '',
      ]) {
        expect(
          url(isRelease: true, requested: requested),
          productionBaseUrl,
          reason: 'release must ignore POWERBILL_ENV=$requested',
        );
      }
    });

    test('cannot reach staging even with a local URL supplied', () {
      expect(
        url(
          isRelease: true,
          requested: 'local',
          localUrl: stagingBaseUrl,
        ),
        productionBaseUrl,
      );
    });

    test('the environment itself is production', () {
      expect(
        resolveEnvironment(isRelease: true, requested: 'staging'),
        PowerbillEnvironment.production,
      );
    });
  });

  group('debug', () {
    test('staging actually reaches staging', () {
      // Without this the whole mechanism could silently degrade to "always
      // production" and every other test here would still pass.
      expect(url(isRelease: false, requested: 'staging'), stagingBaseUrl);
    });

    test('matching is case-insensitive and trimmed', () {
      // Deliberate: case sensitivity would turn STAGING into a silent trip to
      // production, which is safe but is exactly the confusion this mechanism
      // exists to prevent. It cannot weaken the release guarantee, which never
      // reads the value.
      for (final requested in ['STAGING', 'Staging', ' staging', 'staging ']) {
        expect(
          url(isRelease: false, requested: requested),
          stagingBaseUrl,
          reason: requested,
        );
      }
    });

    test('anything unrecognised is production, and does not throw', () {
      for (final requested in ['', 'stagin', 'prod', 'dev', 'nonsense', '  ']) {
        expect(
          url(isRelease: false, requested: requested),
          productionBaseUrl,
          reason: requested,
        );
      }
    });

    test('local uses the URL it was given', () {
      expect(
        url(
          isRelease: false,
          requested: 'local',
          localUrl: 'http://127.0.0.1:8080',
        ),
        'http://127.0.0.1:8080',
      );
    });

    test('local without a URL falls back rather than pointing at nothing', () {
      // An empty base URL fails in a way nobody can read.
      expect(url(isRelease: false, requested: 'local'), productionBaseUrl);
    });
  });

  group('a build with no production URL', () {
    test('a release says so instead of pointing at nothing', () {
      // The old code could only fail later, inside Dio, with an empty base.
      expect(
        () => url(isRelease: true, requested: '', productionUrl: ''),
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            contains('POWERBILL_PRODUCTION_URL'),
          ),
        ),
      );
    });

    test('a debug build carries on', () {
      // Tests and local builds run with no defines at all, and a throw there
      // turns a config gap into a crash in whatever happens to ask for a URL.
      expect(url(isRelease: false, requested: '', productionUrl: ''), isEmpty);
    });

    test('falls back to production when only staging is missing', () {
      // A debug build that asked for staging without being given one should
      // reach the safe service, not refuse to launch.
      expect(
        url(isRelease: false, requested: 'staging', stagingUrl: ''),
        productionBaseUrl,
      );
    });
  });
}
