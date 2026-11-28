/// How serious a log line is, with the label and console colour it prints
/// with.
///
/// In a release build the level also decides what a crash reporter does with
/// the line: the lower three become breadcrumbs, an error a non-fatal report,
/// and a fatal a fatal one.
enum LogEnum {
  /// Detail that only matters while developing. White.
  debug('DEBUG', '\x1B[37m'),

  /// Something worth knowing happened. Cyan.
  info('INFO', '\x1B[36m'),

  /// Something unexpected that the app recovered from. Yellow.
  warning('WARN', '\x1B[33m'),

  /// Something failed. Red.
  error('ERROR', '\x1B[31m'),

  /// Something failed that the app cannot carry on from. Purple.
  fatal('FATAL', '\x1B[35m');

  /// Creates a level printed as [label] in [colorCode].
  const LogEnum(this.label, this.colorCode);

  /// The plain ASCII name printed in front of every line.
  final String label;

  /// ANSI colour code for the level, used on a console that supports it.
  final String colorCode;
}
