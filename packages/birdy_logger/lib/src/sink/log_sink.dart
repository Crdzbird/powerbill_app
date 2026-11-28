import 'package:birdy_logger/src/enum/log_enum.dart';
import 'package:birdy_logger/src/record/birdy_record.dart';

/// Somewhere log records go: the console, a crash reporter, a test.
///
/// Implemented outside this package by anything that needs a dependency this
/// package should not carry, such as a crash reporter.
abstract class LogSink {
  /// Lets subclasses be constant.
  const LogSink();

  /// Whether this sink wants records at [level]. Every level, unless a sink
  /// says otherwise.
  bool accepts(LogEnum level) => true;

  /// Takes [record]. Must not throw.
  void write(BirdyRecord record);
}
