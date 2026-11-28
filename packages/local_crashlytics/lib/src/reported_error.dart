part of 'crashlytics_datasource.dart';

/// One error [MemoryCrashlytics] was asked to report.
final class ReportedError {
  /// [error], reported as a crash when [fatal].
  const factory ReportedError(
    Object error, {
    required bool fatal,
    String? reason,
  }) = ReportedError._;

  const ReportedError._(this.error, {required this.fatal, this.reason});

  /// What was reported.
  final Object error;

  /// Whether it was reported as a crash.
  final bool fatal;

  /// The description sent with it, if any.
  final String? reason;
}
