import 'package:birdy_logger/birdy_logger.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_crashlytics/local_crashlytics.dart';

void main() {
  late MemoryCrashlytics crash;

  setUp(() {
    crash = MemoryCrashlytics();
    BirdyLogger.use([CrashlyticsSink(crash)]);
  });

  tearDown(() => BirdyLogger.use(const []));

  test('debug, info and warning become breadcrumbs and nothing else', () {
    'opened'.blog(tag: 'dashboard');
    'loaded'.blog(tag: 'dashboard', level: LogEnum.info);
    'slow'.blog(tag: 'api', level: LogEnum.warning);

    expect(crash.breadcrumbs, hasLength(3));
    expect(crash.breadcrumbs[0], startsWith('[DEBUG] [dashboard]'));
    expect(crash.breadcrumbs[1], startsWith('[INFO] [dashboard]'));
    expect(crash.breadcrumbs[2], startsWith('[WARN] [api]'));
    expect(crash.errors, isEmpty);
  });

  test('an error is a non-fatal report of the error itself', () {
    final error = StateError('fetch failed');
    'prices'.blog(
      tag: 'api',
      level: LogEnum.error,
      error: error,
      stackTrace: StackTrace.empty,
    );

    expect(crash.errors.single.error, error);
    expect(crash.errors.single.fatal, isFalse);
    expect(crash.errors.single.reason, contains('[ERROR] [api]'));
    expect(crash.breadcrumbs, isEmpty);
  });

  test('a fatal is a fatal report', () {
    'database gone'.blog(level: LogEnum.fatal);

    expect(crash.errors.single.fatal, isTrue);
    expect(crash.errors.single.error, 'database gone');
  });
}
