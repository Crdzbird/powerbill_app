import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The recommended slot's card, washed in the band the slot sits in.
///
/// It was the brand's pale blue container, which said "this is a card" and
/// nothing else. Washed in the slot's own band, from the corner the time is
/// read from, it says what kind of hours these are before a figure is read:
/// green almost always, since the cheapest slot of the day is chosen for
/// being cheap, and amber on the flat days when even the best is ordinary.
///
/// The tint is blended onto the card's own surface rather than laid over
/// whatever is behind it, so the card stays opaque and the page does not show
/// through the lighter end.
BoxDecoration windowCardSurface(BuildContext context, Color band) {
  final dark = Theme.of(context).brightness == Brightness.dark;
  final base = dark
      ? context.colorScheme.surfaceContainerHigh
      : context.colorScheme.surfaceContainerLowest;
  Color tinted(double alpha) =>
      Color.alphaBlend(band.withValues(alpha: alpha), base);

  return BoxDecoration(
    gradient: LinearGradient(
      begin: AlignmentDirectional.topStart,
      end: AlignmentDirectional.bottomEnd,
      colors: [tinted(dark ? 0.2 : 0.18), tinted(dark ? 0.06 : 0.04)],
    ),
    borderRadius: BorderRadius.circular(PowerbillRadius.xl),
    border: Border.all(color: band.withValues(alpha: 0.28)),
  );
}
