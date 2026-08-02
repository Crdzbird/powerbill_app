/// Enum representing different log levels with associated emojis and
/// color codes.
// This enum is used to categorize log messages in the Birdy Logger package.
// Each log level has a unique emoji and a color code for console output.
enum LogEnum {
  /// White debug message, typically used for detailed information.
  debug('💬', '\x1B[37m'),

  /// Cyan info message, used for general information.
  info('ℹ️', '\x1B[36m'),

  /// Yellow success message, indicating successful operations.
  warning('⚠️', '\x1B[33m'),

  /// Red success message, indicating successful operations.
  error('❌', '\x1B[31m'),

  /// Purple fatal message, indicating critical errors that may cause
  /// application failure.
  fatal('💥', '\x1B[35m');

  /// Creates a new instance of [LogEnum] with the specified emoji and
  /// color code.
  const LogEnum(this.emoji, this.colorCode);

  /// Emoji representing the log level.
  final String emoji;

  /// ANSI color code for the log level, used for console output.
  final String colorCode;
}
