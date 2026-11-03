import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The current band, washed down from the top of the screen.
///
/// The verdict is the screen's answer, and until now it was only a word. A
/// wash of its colour behind everything makes it the room the reader is
/// standing in: green before the eye has found a single figure. The word and
/// the glyph still carry it, so nothing here is the only channel, and the
/// colour comes from the same ramp the colour-vision correction already maps.
///
/// It fades out before the chart, so the curve is drawn on the plain surface
/// it was designed against, and it is strongest behind the frosted bar, which
/// is what the bar needs to frost.
///
/// It changes once an hour at most, and only then does it move: a slow
/// crossfade to the next band, which is state indication rather than
/// decoration. Under reduced motion that crossfade is cut to the short
/// opacity-only budget rather than removed, since a colour change is the
/// gentle kind that setting asks for.
final class BandWash extends StatelessWidget {
  /// Washes [child] in [colour], or in nothing when [colour] is null.
  const BandWash({required this.colour, required this.child, super.key});

  /// The band's colour, or null for a day with no verdict.
  final Color? colour;

  /// The screen.
  final Widget child;

  static const Duration _crossfade = Duration(milliseconds: 700);

  double _strength(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? 0.26 : 0.16;

  /// The band's hue at a lightness a wash can carry. The peak's maroon, thinned
  /// to a sixth, is a grey with a hint of purple: the hue survives and the
  /// warning does not.
  static Color _lifted(Color colour) {
    final hsl = HSLColor.fromColor(colour);
    return hsl.withLightness(hsl.lightness.clamp(0.48, 1.0)).toColor();
  }

  @override
  Widget build(BuildContext context) {
    final surface = context.colorScheme.surface;
    final strength = _strength(context);
    final colour = this.colour;
    return ColoredBox(
      color: surface,
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(end: colour == null ? surface : _lifted(colour)),
        duration: MediaQuery.disableAnimationsOf(context)
            ? PowerbillMotion.reducedMotionMax
            : _crossfade,
        curve: PowerbillMotion.easeStandard,
        child: child,
        builder: (_, tint, washed) => DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0, 0.42, 0.78],
              colors: [
                (tint ?? surface).withValues(alpha: strength),
                (tint ?? surface).withValues(alpha: strength * 0.4),
                (tint ?? surface).withValues(alpha: 0),
              ],
            ),
          ),
          child: washed,
        ),
      ),
    );
  }
}
