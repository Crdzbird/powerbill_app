import 'package:birdy_logger/src/birdy_logger.dart';
import 'package:birdy_logger/src/enum/log_enum.dart';
import 'package:birdy_logger/src/record/birdy_record.dart';

/// Logs any object through [BirdyLogger].
extension BirdyLoggerExtension on Object {
  /// Logs this object at [level], tagged with [tag].
  ///
  /// [error] and [stackTrace] travel with the record, so an error sink can
  /// report the failure rather than only its description.
  void blog({
    String tag = 'APP',
    LogEnum level = LogEnum.debug,
    Object? error,
    StackTrace? stackTrace,
  }) => BirdyLogger.write(
    BirdyRecord(
      level: level,
      message: toString(),
      time: DateTime.now(),
      tag: tag,
      error: error,
      stackTrace: stackTrace,
    ),
  );
}
