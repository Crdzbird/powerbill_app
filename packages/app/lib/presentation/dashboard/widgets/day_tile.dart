import 'package:app/presentation/widgets/raised_surface.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// One fact about the day, set as a tile under the curve.
///
/// A label, a figure and a line saying what the figure means, in that order
/// and in that weight, so two tiles side by side are read the same way and
/// compared at a glance.
///
/// Read as one element by a screen reader: label, figure and meaning in a
/// single announcement, the way they are read by eye.
final class DayTile extends StatelessWidget {
  /// Creates the tile.
  const DayTile({
    required this.label,
    required this.value,
    required this.detail,
    this.valueColour,
    this.glyph,
    this.glyphColour,
    super.key,
  });

  /// What the tile is about.
  final String label;

  /// The figure, already formatted, and already fenced left to right by the
  /// caller when it is a number: it is sometimes a sentence, which must not be.
  final String value;

  /// What the figure means.
  final String detail;

  /// The figure's colour, when it belongs to a band.
  final Color? valueColour;

  /// A band glyph before [detail], and its colour. The glyph is what carries
  /// the meaning without colour, so it is never shown in colour alone.
  final String? glyph;
  final Color? glyphColour;

  @override
  Widget build(BuildContext context) {
    final quiet = context.colorScheme.onSurfaceVariant;

    return MergeSemantics(
      child: DecoratedBox(
        decoration: raisedSurface(context),
        child: Padding(
          padding: const EdgeInsets.all(PowerbillSpacing.space4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: PowerbillSpacing.space1,
            children: [
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.labelMedium?.copyWith(color: quiet),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  value,
                  style: context.textTheme.titleLarge?.copyWith(
                    color: valueColour,
                    fontWeight: FontWeight.w700,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    if (glyph != null)
                      TextSpan(
                        text: '$glyph ',
                        style: TextStyle(color: glyphColour),
                        semanticsLabel: '',
                      ),
                    TextSpan(text: detail),
                  ],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.textTheme.bodySmall?.copyWith(color: quiet),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
