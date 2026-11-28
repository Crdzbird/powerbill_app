import 'package:equatable/equatable.dart';

/// A daily window in which alerts still arrive, but silently.
///
/// [start] and [end] are minutes since local midnight. A [start] later than
/// [end] runs past midnight, which is the usual shape: ten at night to eight
/// in the morning.
final class QuietHours extends Equatable {
  /// A window from [start] to [end], on when [enabled].
  const factory QuietHours({bool enabled, int start, int end}) = QuietHours._;

  const QuietHours._({
    this.enabled = false,
    this.start = defaultStart,
    this.end = defaultEnd,
  });

  /// Ten in the evening.
  static const int defaultStart = 22 * 60;

  /// Eight in the morning.
  static const int defaultEnd = 8 * 60;

  /// Minutes in a day, the exclusive upper bound of [start] and [end].
  static const int minutesInDay = 24 * 60;

  /// Whether alerts are quietened at all.
  final bool enabled;

  /// Where the window opens, in minutes since local midnight.
  final int start;

  /// Where it closes, in minutes since local midnight. Not included.
  final int end;

  /// Whether [local], a wall-clock time, falls inside the window.
  ///
  /// An empty window, where [start] equals [end], covers nothing.
  bool covers(DateTime local) {
    if (!enabled || start == end) return false;
    final minute = local.hour * 60 + local.minute;
    if (start < end) return minute >= start && minute < end;
    return minute >= start || minute < end;
  }

  /// A copy with whichever of the three is given replaced.
  QuietHours copyWith({bool? enabled, int? start, int? end}) => QuietHours(
    enabled: enabled ?? this.enabled,
    start: (start ?? this.start) % minutesInDay,
    end: (end ?? this.end) % minutesInDay,
  );

  @override
  List<Object?> get props => [enabled, start, end];
}
