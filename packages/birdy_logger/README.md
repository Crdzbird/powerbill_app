# Birdy Logger

Structured logging that goes to whichever sinks the app chooses. The package
depends on nothing but Flutter's test framework, so a crash reporter, a file
or anything else plugs in by implementing `LogSink` in its own package.

## Use

```dart
BirdyLogger.use(kDebugMode ? [const ConsoleSink()] : [CrashlyticsSink(crash)]);

'prices loaded'.blog(tag: 'dashboard', level: LogEnum.info);
error.blog(tag: 'api', level: LogEnum.error, error: error, stackTrace: stack);
```

## Levels

`debug`, `info`, `warning`, `error` and `fatal`. The console prints each as a
plain ASCII label, `[DEBUG] [tag] time message`, coloured where the console
supports it. What a sink does with each level is up to the sink.

## Tests

```sh
flutter test
```
