/// How much backdrop blur a glass surface applies.
///
/// Three tiers rather than a free `double`, because the blur radius is what
/// decides whether the surface reads as chrome or as fog, and because every
/// distinct sigma on screen is a separate expensive filter.
enum GlassBlur {
  /// Chips and small pills.
  thin(12, 8),

  /// Bars and sheets — the default for app chrome.
  regular(24, 16),

  /// Dialogs and full overlays.
  thick(40, 28);

  const GlassBlur(this.sigma, this.thickness);

  /// The blur sigma applied to the backdrop.
  final double sigma;

  /// How deep the pane is, which is what the renderer bends light through.
  ///
  /// Tied to the blur rather than set separately: a surface that scatters more
  /// is a thicker piece of glass, and letting the two drift apart gives you a
  /// pane that refracts like a slab but blurs like a film.
  final double thickness;
}
