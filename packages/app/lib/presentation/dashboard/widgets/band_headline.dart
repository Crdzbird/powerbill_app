import 'package:material_ui/material_ui.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// Today's verdict on this hour, set as the screen's headline.
///
/// ## Why this is the largest thing on the dashboard
///
/// It used to be a line of `titleSmall` under a five-decimal figure three
/// times its size. That put the screen's biggest type on the part nobody acts
/// on and its smallest on the part everybody does: the number says what power
/// costs, and this says whether to use it now. Nobody opens an electricity
/// app to read 0.03395.
///
/// The glyph stays beside the word. It is the channel that survives a
/// greyscale screen, a screenshot and every colour-vision correction the app
/// offers, so it is not decoration to be dropped once the word is big enough
/// to read.
///
/// ## Scaled down rather than wrapped
///
/// "Por encima de la media" at display size is wider than a phone, and a
/// verdict broken across two lines mid-word stops reading as one word. The
/// same holds at the accessibility text sizes, which is where a fixed layout
/// would clip it instead.
final class BandHeadline extends StatelessWidget {
  /// Creates the headline.
  const BandHeadline({required this.band, required this.colour, super.key});

  /// Where this hour sits within its day.
  final PriceBand band;

  /// The band's colour, resolved once by the parent.
  final Color colour;

  /// The band in words, in the language on screen.
  String _label(BuildContext context) => switch (band) {
    PriceBand.cheap => context.l10n.bandCheap,
    PriceBand.average => context.l10n.bandAverage,
    PriceBand.above => context.l10n.bandAbove,
    PriceBand.top => context.l10n.bandTop,
  };

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: PowerbillSpacing.space3,
        children: [
          Text(
            band.glyph,
            style: context.textTheme.titleLarge?.copyWith(color: colour),
            semanticsLabel: '',
          ),
          Text(
            _label(context),
            style: context.textTheme.displaySmall?.copyWith(
              color: colour,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
