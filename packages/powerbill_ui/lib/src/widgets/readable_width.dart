import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/src/adaptive/powerbill_context.dart';
import 'package:powerbill_ui/src/layout/powerbill_layout.dart';

/// Stops its child growing past the width class's readable width, and centres
/// what is left.
///
/// ## Why this exists as a widget
///
/// `PowerbillLayout` has carried a `contentMaxWidth` since the breakpoints
/// were written, and for most of that time it had exactly one consumer,
/// `AdaptiveScrollView`. A screen that was not a scroll view therefore had no
/// way to use the token short of writing out the `Align` and the
/// `ConstrainedBox` itself, which is why the ones that needed it most went
/// without.
///
/// ## What it is for
///
/// A row whose label sits at one edge and whose value sits at the other. At
/// phone width that is a row; at seven hundred points apart it is a journey,
/// and the reader has to look twice to be sure the figure belongs to the
/// label. It is not about line length, which is why it is applied to blocks
/// of controls and figures rather than to everything.
///
/// The cap only ever removes width, so nothing changes on a phone, where the
/// token is null.
final class ReadableWidth extends StatelessWidget {
  const ReadableWidth({required this.child, this.maxWidth, super.key});

  /// What to cap.
  final Widget child;

  /// Overrides the width class's own cap. Null means the token, which is
  /// [PowerbillLayout.readableWidth] on a tablet and no cap on a phone.
  final double? maxWidth;

  @override
  Widget build(BuildContext context) {
    final cap = maxWidth ?? context.layout.contentMaxWidth;
    if (cap == null) return child;

    return Align(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: cap),
        child: child,
      ),
    );
  }
}
