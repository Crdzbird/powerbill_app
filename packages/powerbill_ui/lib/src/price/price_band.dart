/// Where a price sits within its day, as four display bands.
///
/// The glyph is not decoration. It carries the whole meaning on its own, so
/// the band survives greyscale, a screenshot, and every colour-vision type the
/// daltonism package corrects for. Colour is the second channel, never the
/// only one.
enum PriceBand {
  /// Clearly below the day's average — the hours worth waiting for.
  cheap('▼'),

  /// Around the average.
  average('●'),

  /// Above the average, but not the peak.
  above('▲'),

  /// The dearest part of the day.
  top('▲▲');

  const PriceBand(this.glyph);

  /// The indicator rendered next to the price.
  final String glyph;

  /// How far from the average, as a fraction of the day's spread, a price has
  /// to be before it stops counting as average.
  static const double averageBand = 0.15;

  /// How far above the average, as a fraction of the spread, a price has to be
  /// before it counts as the peak rather than merely expensive.
  static const double peakBand = 0.40;

  /// Bands [value] against the day it belongs to.
  ///
  /// These are `double`s on purpose, and they are the one place in the app
  /// where that is allowed: this is a visual bucket, not money. The amount
  /// shown to the user is still the exact string the API sent, and nothing
  /// here is ever summed, compared for equality, or billed. Feed it the same
  /// stats the screen already displays.
  ///
  /// A day whose prices are all identical is [average] throughout — with no
  /// spread there is no cheap hour to point at.
  static PriceBand of(
    double value, {
    required double min,
    required double max,
    required double average,
  }) {
    final spread = max - min;
    if (spread <= 0) return PriceBand.average;

    final deviation = (value - average) / spread;
    if (deviation <= -averageBand) return PriceBand.cheap;
    if (deviation < averageBand) return PriceBand.average;
    if (deviation < peakBand) return PriceBand.above;
    return PriceBand.top;
  }
}
