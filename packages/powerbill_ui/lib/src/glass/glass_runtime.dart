import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/glass/glass.dart';
import 'package:powerbill_ui/src/glass/glass_scope.dart';

/// The two setup calls the glass renderer needs, kept behind the app's own
/// name so the shader package stays an implementation detail of [Glass].
///
/// Everything else in this library is a widget you can drop anywhere. These
/// two are not: the shaders have to be compiled before the first frame that
/// uses them, and the renderer needs one host high in the tree to capture the
/// backdrop into. Both belong to whoever owns `main`, which is the app.
abstract final class GlassRuntime {
  /// Compiles the shaders and warms the pipeline.
  ///
  /// Failure here must never take the app down with it. A device that cannot
  /// compile the shaders should lose the effect and keep the electricity
  /// prices — the same bargain [GlassScope] makes for every other reason glass
  /// might be unavailable.
  static Future<void> initialize() async {
    try {
      await LiquidGlassWidgets.initialize();
    } on Object catch (_) {
      // Swallowed on purpose. `Glass` degrades to its solid surface on its
      // own, so there is nothing for a caller to do about this and nothing
      // for the user to see.
    }
  }

  /// Hosts the backdrop capture the renderer draws through.
  ///
  /// The brightness resolver is wired to `Theme.maybeBrightnessOf` so the
  /// material follows the app's own light/dark choice rather than the
  /// device's — the two are allowed to disagree, because the app has a theme
  /// setting of its own.
  /// The renderer honours reduce-transparency and increase-contrast by
  /// default, which is a second line behind the checks [GlassScope] already
  /// makes — left alone deliberately rather than passed explicitly.
  ///
  /// [LiquidGlassWidgets.wrap]'s adaptive quality benchmarks the device and
  /// sets a ceiling every glass surface is capped to. The frosted surface asks
  /// for the premium tier, which
  /// means "premium if this device can take it" rather than "premium always" —
  /// without this scope there is nothing to answer the second half of that,
  /// and a cheap phone would be asked to run the full pipeline under a
  /// scrolling list.
  static Widget wrap({required Widget child}) => LiquidGlassWidgets.wrap(
    adaptiveQuality: true,
    brightnessResolver: Theme.maybeBrightnessOf,
    child: child,
  );
}
