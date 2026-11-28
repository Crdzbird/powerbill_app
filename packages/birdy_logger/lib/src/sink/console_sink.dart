import 'dart:developer' as developer;

import 'package:birdy_logger/src/record/birdy_record.dart';
import 'package:birdy_logger/src/sink/log_sink.dart';

/// Prints every record to the developer console, for debug builds.
final class ConsoleSink extends LogSink {
  /// Prints through [printer], in colour when [colors].
  const ConsoleSink({this.colors = true, this.printer = _developerLog});

  /// Whether the level's ANSI colour wraps the line.
  final bool colors;

  /// Where a formatted line goes.
  final void Function(String line) printer;

  /// What [record] prints as.
  String format(BirdyRecord record) {
    final stack = record.stackTrace == null ? '' : '\n${record.stackTrace}';
    final text = '${record.line}$stack';
    if (!colors) return text;
    return '${record.level.colorCode}$text\x1B[0m';
  }

  @override
  void write(BirdyRecord record) => printer(format(record));

  static void _developerLog(String line) => developer.log(line);
}
