/// The `resolution` query parameter of `GET /api/powerbills`.
///
/// `meta.resolution` reports which one the response actually used.
enum PriceResolutionEnum {
  /// Whatever the source publishes.
  ///
  /// 24 rows a day for the regulated series, but **96** for `omie_spot`,
  /// which is published on 15-minute intervals. Nothing may assume 24.
  native('native'),

  /// Collapses a sub-hourly series into 24 time-weighted values.
  ///
  /// Still not a guarantee of 24 rows: Spain has a genuine 23-hour day in
  /// March and a 25-hour day in October. Drive the UI from the returned rows.
  hourly('hourly');

  const PriceResolutionEnum(this.wire);

  /// The literal string the API expects.
  final String wire;
}
