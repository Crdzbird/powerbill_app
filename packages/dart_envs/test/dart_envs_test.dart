import 'package:dart_envs/dart_envs.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('DartEnvs is a singleton', () {
    final instance1 = DartEnvs();
    final instance2 = DartEnvs();
    expect(instance1, same(instance2));
  });

  test('baseUrl defaults to production, never to nothing', () {
    // It used to be the raw --dart-define of a URL, so an undefined build got
    // the empty string and any build could be pointed anywhere. Both of those
    // are gone: with no defines at all this is production.
    expect(DartEnvs().baseUrl, productionBaseUrl);
    expect(DartEnvs().environment, PowerbillEnvironment.production);
  });
}
