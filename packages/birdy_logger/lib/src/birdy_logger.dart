import 'package:birdy_logger/src/record/birdy_record.dart';
import 'package:birdy_logger/src/sink/log_sink.dart';

/// Hands every record to the sinks the app chose at start-up.
///
/// Which sinks is the app's decision, usually by build mode: the console
/// while developing, a crash reporter in release. With none chosen, records
/// go nowhere.
abstract final class BirdyLogger {
  static List<LogSink> _sinks = const [];

  /// The sinks records currently go to.
  static List<LogSink> get sinks => _sinks;

  /// Sends every record from now on to [sinks], and only to them.
  static void use(List<LogSink> sinks) => _sinks = List.unmodifiable(sinks);

  /// Hands [record] to every sink that accepts its level. A sink that throws
  /// is skipped: logging must never be the thing that breaks the app.
  static void write(BirdyRecord record) {
    for (final sink in _sinks) {
      if (!sink.accepts(record.level)) continue;
      try {
        sink.write(record);
      } on Object {
        continue;
      }
    }
  }
}
