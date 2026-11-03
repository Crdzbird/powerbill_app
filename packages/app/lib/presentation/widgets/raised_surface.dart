import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A card raised off the page: a lighter surface, a hairline and a soft
/// shadow.
///
/// Not glass. The frosted material is a shader, and every tab already spends
/// its budget of two on the bars: a third over the prices would cost frames
/// on the screens people open most. Shared by the dashboard's tiles and the
/// Compare cards so the two read as the same kind of object.
BoxDecoration raisedSurface(BuildContext context) {
  final dark = Theme.of(context).brightness == Brightness.dark;
  return BoxDecoration(
    color: dark
        ? context.colorScheme.surfaceContainerHigh
        : context.colorScheme.surfaceContainerLowest,
    borderRadius: BorderRadius.circular(PowerbillRadius.xl),
    border: Border.all(
      color: context.colorScheme.outlineVariant.withValues(alpha: 0.5),
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: dark ? 0.28 : 0.06),
        blurRadius: 24,
        offset: const Offset(0, 8),
      ),
    ],
  );
}
