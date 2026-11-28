import 'dart:async';

import 'package:birdy_logger/birdy_logger.dart';
import 'package:local_crashlytics/src/crashlytics_datasource.dart';

/// Sends log records to the crash reporter, for release builds.
///
/// Debug, info and warning lines become breadcrumbs, read alongside the next
/// report. An error is a non-fatal report and a fatal one a crash, each
/// carrying the line as its reason.
final class CrashlyticsSink extends LogSink {
  /// Reports through [crash].
  const CrashlyticsSink(this.crash);

  /// Where records go.
  final CrashlyticsDatasource crash;

  @override
  void write(BirdyRecord record) => unawaited(switch (record.level) {
    LogEnum.debug || LogEnum.info || LogEnum.warning => crash.log(record.line),
    LogEnum.error => _report(record, fatal: false),
    LogEnum.fatal => _report(record, fatal: true),
  });

  Future<void> _report(BirdyRecord record, {required bool fatal}) =>
      crash.recordError(
        record.error ?? record.message,
        record.stackTrace ?? StackTrace.current,
        fatal: fatal,
        reason: record.line,
      );
}
