import 'package:local_powerbill/local_powerbill.dart';

/// The chart's y-range for [rows], in `double` because fl_chart plots in
/// one, and converted from the exact `Decimal` prices at this last step only:
/// these are pixel bounds, not stored values.
///
/// Nothing clamps at zero: the wholesale series goes below zero when Spanish
/// solar output is high, and a floor would hide every negative hour. A flat
/// day gives `min == max`, a degenerate strip, so that range is padded too,
/// and there is headroom either way.
({double min, double max}) trendYRange(List<PowerbillEntity> rows) {
  final low = rows.lowestAmount?.toDouble();
  final high = rows.highestAmount?.toDouble();
  if (low == null || high == null) return (min: 0, max: 1);
  if (low == high) {
    final pad = low == 0 ? 0.01 : low.abs() * 0.1;
    return (min: low - pad, max: high + pad);
  }
  final headroom = (high - low) * 0.08;
  return (min: low - headroom, max: high + headroom);
}
