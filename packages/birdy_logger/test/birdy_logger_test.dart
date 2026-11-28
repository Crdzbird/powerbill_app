import 'package:birdy_logger/birdy_logger.dart';
import 'package:flutter_test/flutter_test.dart';

final class _Recording extends LogSink {
  final List<BirdyRecord> records = [];

  @override
  void write(BirdyRecord record) => records.add(record);
}

final class _ErrorsOnly extends _Recording {
  @override
  bool accepts(LogEnum level) => level.index >= LogEnum.error.index;
}

final class _Throwing extends LogSink {
  const _Throwing();

  @override
  void write(BirdyRecord record) => throw StateError('broken sink');
}

void main() {
  final time = DateTime.utc(2026, 11, 28, 12);

  BirdyRecord record(LogEnum level) => BirdyRecord(
    level: level,
    message: 'prices loaded',
    time: time,
    tag: 'dashboard',
    error: level.index >= LogEnum.error.index ? StateError('x') : null,
    stackTrace: StackTrace.empty,
  );

  tearDown(() => BirdyLogger.use(const []));

  test('console output is plain ASCII at every level', () {
    final lines = <String>[];
    final sink = ConsoleSink(colors: false, printer: lines.add);
    for (final level in LogEnum.values) {
      sink.write(record(level));
    }
    for (final line in lines) {
      expect(
        line.runes.every((rune) => rune == 10 || (rune >= 32 && rune < 127)),
        isTrue,
        reason: line,
      );
    }
    expect(lines.first, startsWith('[DEBUG] [dashboard] 2026-11-28T12:00'));
  });

  test('no level carries anything but ASCII', () {
    for (final level in LogEnum.values) {
      expect(level.label, matches(RegExp(r'^[A-Z]+$')));
      expect(level.colorCode, matches(RegExp(r'^\x1B\[\d+m$')));
    }
  });

  test('colour wraps the line and is reset after it', () {
    final line = const ConsoleSink().format(record(LogEnum.error));
    expect(line, startsWith(LogEnum.error.colorCode));
    expect(line, endsWith('\x1B[0m'));
  });

  test('blog reaches every sink chosen, with its error and stack', () {
    final sink = _Recording();
    BirdyLogger.use([const _Throwing(), sink]);
    final error = StateError('boom');

    'fetch failed'.blog(
      tag: 'api',
      level: LogEnum.error,
      error: error,
      stackTrace: StackTrace.empty,
    );

    expect(sink.records.single.message, 'fetch failed');
    expect(sink.records.single.level, LogEnum.error);
    expect(sink.records.single.error, error);
    expect(sink.records.single.tag, 'api');
  });

  test('a sink gets only the levels it accepts', () {
    final sink = _ErrorsOnly();
    BirdyLogger.use([sink]);
    for (final level in LogEnum.values) {
      level.name.blog(level: level);
    }
    expect(sink.records.map((it) => it.level), [LogEnum.error, LogEnum.fatal]);
  });

  test('with no sinks chosen, logging goes nowhere and does not throw', () {
    expect(() => 'quiet'.blog(), returnsNormally);
  });
}
