import 'package:equatable/equatable.dart';

/// The `meta` block that accompanies every PowerBill API response.
///
/// ```json
/// "meta": {
///   "timezone": "Europe/Madrid",
///   "count": 24,
///   "source": "ree_pvpc",
///   "resolution": "native"
/// }
/// ```
final class ResponseMeta extends Equatable {
  const ResponseMeta({
    this.timezone = 'Europe/Madrid',
    this.count = 0,
    this.source,
    this.resolution,
  });

  /// Decodes a `meta` object. A missing block yields defaults rather than
  /// throwing — `meta` is informational, it must never fail a response.
  factory ResponseMeta.fromMap(Map<String, dynamic>? map) {
    if (map == null) return const ResponseMeta();
    return ResponseMeta(
      timezone: map['timezone'] as String? ?? 'Europe/Madrid',
      count: map['count'] as int? ?? 0,
      source: map['source'] as String?,
      resolution: map['resolution'] as String?,
    );
  }

  /// The IANA zone the `local_*` display fields are rendered in.
  ///
  /// Informational only. Do NOT feed this to a timezone library to re-derive
  /// the local fields — they arrive pre-rendered precisely so the client never
  /// has to do that. See `Powerbill.localStartTime`.
  final String timezone;

  /// How many rows the `data` block holds.
  ///
  /// Never assume 24. The wholesale series publishes 96 rows on 15-minute
  /// intervals, and Spain has a genuine 23-hour day in March and a 25-hour day
  /// in October.
  final int count;

  /// Which price series these rows came from, e.g. `ree_pvpc`.
  ///
  /// Read from the returned rows rather than echoed from the request, so it is
  /// accurate even when no `source` was supplied. Surface it in the UI so the
  /// user can tell which series they are looking at.
  final String? source;

  /// `native` or `hourly` — which resolution the response actually used.
  final String? resolution;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [timezone, count, source, resolution];
}
