/// How much backdrop blur a glass surface applies.
///
/// Three tiers rather than a free `double`, because the blur radius is what
/// decides whether the surface reads as chrome or as fog, and because every
/// distinct sigma on screen is a separate expensive filter.
enum GlassBlur {
  /// Chips and small pills.
  thin(12),

  /// Bars and sheets — the default for app chrome.
  regular(24),

  /// Dialogs and full overlays.
  thick(40);

  const GlassBlur(this.sigma);

  /// The blur sigma passed to the backdrop filter.
  final double sigma;
}
