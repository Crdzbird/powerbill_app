import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/adaptive/powerbill_context.dart';
import 'package:powerbill_ui/src/glass/glass.dart';
import 'package:powerbill_ui/src/tokens/powerbill_radius.dart';

/// A raised block of content, in each platform's idea of one.
///
/// ## There is no `CupertinoCard`, and that is the point
///
/// Material's `Card` is an elevated surface with a shadow. iOS has no such
/// thing: grouped content sits in a rounded, *unelevated* container filled
/// with `secondarySystemGroupedBackground`, and the separation comes from the
/// fill against the page rather than from a shadow. Shipping a Material `Card`
/// to iOS is not a small mismatch, it is the one Material texture people
/// notice most.
///
/// So this is not a wrapper around `Card` with a flag. On Material it is a
/// `Card`; on Apple it is the grouped container, and neither pretends to be
/// the other.
///
/// ## Glass
///
/// Opt-in, and off by default, which is the opposite of the chrome widgets.
/// These carry content rather than frame it, and a translucent card over a
/// scrolling list is where the effect stops being legible: the text behind
/// shows through the text in front. `glass: true` is for a card that sits over
/// something worth seeing, and the ambient glass scope still has the final
/// say.
class PlatformCard extends StatelessWidget {
  /// Creates the card.
  const PlatformCard({
    required this.child,
    super.key,
    this.margin,
    this.color,
    this.glass = false,
  });

  /// The content.
  final Widget child;

  /// Room around the block. Null takes each platform's own default.
  final EdgeInsetsGeometry? margin;

  /// Overrides the surface colour on both platforms.
  final Color? color;

  /// Asks for the chrome material. The scope can still say no.
  final bool glass;

  @override
  Widget build(BuildContext context) {
    if (glass) {
      return Padding(
        padding: margin ?? EdgeInsets.zero,
        child: Glass(glass: true, glassByDefault: false, child: child),
      );
    }
    if (!context.isApple) {
      return Card(margin: margin, color: color, child: child);
    }
    return Padding(
      padding: margin ?? const EdgeInsets.symmetric(horizontal: 16),
      child: DecoratedBox(
        decoration: BoxDecoration(
          // The grouped fill, not a shadow. On iOS the page behind is the
          // darker surface and the card is the lighter one, which is the
          // reverse of Material's arrangement.
          color:
              color ??
              CupertinoColors.secondarySystemGroupedBackground.resolveFrom(
                context,
              ),
          borderRadius: BorderRadius.circular(PowerbillRadius.lg),
        ),
        child: child,
      ),
    );
  }
}
