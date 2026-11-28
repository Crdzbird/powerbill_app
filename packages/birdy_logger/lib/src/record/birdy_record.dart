import 'package:birdy_logger/src/enum/log_enum.dart';

/// One thing logged: what, how serious, where from and when.
final class BirdyRecord {
  /// A [level] record of [message], from [tag], at [time].
  const factory BirdyRecord({
    required LogEnum level,
    required String message,
    required DateTime time,
    String tag,
    Object? error,
    StackTrace? stackTrace,
  }) = BirdyRecord._;

  const BirdyRecord._({
    required this.level,
    required this.message,
    required this.time,
    this.tag = 'APP',
    this.error,
    this.stackTrace,
  });

  /// How serious it is.
  final LogEnum level;

  /// What happened.
  final String message;

  /// When it was logged.
  final DateTime time;

  /// Which part of the app logged it.
  final String tag;

  /// The error behind it, when there is one.
  final Object? error;

  /// Where the error was thrown, when known.
  final StackTrace? stackTrace;

  /// The record as one plain line: `[LEVEL] [tag] time message`, with the
  /// error after a bar when there is one.
  String get line {
    final cause = error == null ? '' : ' | $error';
    return '[${level.label}] [$tag] ${time.toIso8601String()} $message$cause';
  }
}
