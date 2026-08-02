import 'dart:developer';
import 'dart:io';

import 'package:birdy_logger/src/enum/log_enum.dart';

/// Adds structured logging to any object.
extension BirdyLoggerExtension on Object {
  /// Logs this object at [level], tagged with [tag].
  ///
  /// A no-op unless [isDebug]. [showCallerInfo] prefixes the call site.
  void blog({
    bool isDebug = true,
    String tag = 'APP',
    LogEnum level = LogEnum.debug,
    bool enableColors = true,
    bool showCallerInfo = false,
  }) {
    if (!isDebug) return;
    final now = DateTime.now().toIso8601String();

    final color = (enableColors && _supportsAnsiColors) ? level.colorCode : '';
    final reset = (enableColors && _supportsAnsiColors) ? '\x1B[0m' : '';

    final callerInfo = showCallerInfo ? _getCallerInfo() : '';
    final callerSection = callerInfo.isNotEmpty ? ' $callerInfo' : '';

    final message = '${level.emoji} [$tag:$callerSection] $now $this';
    log('$color$message$reset');
  }

  bool get _supportsAnsiColors =>
      !Platform.isWindows || stdout.supportsAnsiEscapes;

  String _getCallerInfo() {
    try {
      final line = StackTrace.current.toString().split('\n')[2].trim();
      final match = RegExp(r'\((.+?):(\d+):\d+\)$').firstMatch(line);
      if (match != null) {
        final file =
            match.group(1)?.split(Platform.pathSeparator).last ?? 'unknown';
        final lineNum = match.group(2) ?? '0';
        return '$file:$lineNum';
      }
    } catch (_) {
      return '';
    }
    return '';
  }
}
