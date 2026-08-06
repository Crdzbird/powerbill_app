import 'package:flutter/material.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// The same material behind a [SliverAppBar].
///
/// A sliver cannot be wrapped, so the glass goes in `flexibleSpace` — behind
/// the bar's content, filling the same box, inset so it floats like every
/// other pane. Null when the material is off, which is what `flexibleSpace`
/// expects for "nothing here".
Widget? glassFlexibleSpace(BuildContext context) {
  if (!GlassScope.isActiveIn(context)) return null;
  return const Padding(
    padding: EdgeInsets.all(PowerbillSpacing.space2),
    child: Glass(radius: PowerbillRadius.xl, child: SizedBox.expand()),
  );
}
