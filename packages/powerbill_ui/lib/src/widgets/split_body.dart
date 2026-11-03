import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A page's content as one column on a handset and two side by side above it.
///
/// The list screens all have the same shape: a thing the reader came for, and
/// a tail of things worth knowing once they have it. On a phone that tail can
/// only go underneath, so the screen is long and the second half is below the
/// fold. Given the width to put the tail alongside instead, the whole screen
/// is one view and the wasted half of a tablet carries something.
///
/// [primary] is what the screen is for and keeps the left column. [secondary]
/// is the tail. On one column they simply run in that order, which is the
/// order they were already in.
///
/// Splitting on width alone is right here, unlike on the dashboard: this is a
/// scrolling list rather than a screen that centres in the viewport, so a
/// landscape phone gains from it too, and a short screen is exactly where
/// halving the scroll helps most.
class SplitBody extends StatelessWidget {
  const SplitBody({
    required this.primary,
    required this.secondary,
    super.key,
  });

  /// What the screen is for.
  final List<Widget> primary;

  /// What is worth knowing once the reader has it.
  final List<Widget> secondary;

  /// Two readable columns and the gutter between them.
  ///
  /// Wider than [PowerbillLayout.readableWidth] because it holds two of
  /// something, and still capped, because a column half of 1366 points across
  /// is not a column anybody wants to read a card in.
  static const double splitWidth = 1000;

  /// The narrowest this will divide.
  ///
  /// Below it the two columns come out narrower than a phone, which is a
  /// worse screen than the long one it replaced rather than a better one. It
  /// is measured, not assumed from the window: the navigation rail takes its
  /// share first, so a 667 point landscape phone offers 584 here and would
  /// otherwise have split into columns of 284. That is where the cards
  /// started overflowing.
  static const double _minSplitWidth = 720;

  /// The cap for the scroll view around a [SplitBody].
  ///
  /// Null on a handset, where there is one column and the width class's own
  /// cap already says what to do with it.
  static double? capFor(BuildContext context) =>
      context.breakpoint.usesNavigationRail ? splitWidth : null;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (lContext, constraints) => constraints.maxWidth >= _minSplitWidth
        ? _twoColumns(lContext)
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [...primary, ...secondary],
          ),
  );

  /// The two columns, top-aligned rather than stretched: they are different
  /// lengths and neither should be padded out to match the other.
  Widget _twoColumns(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.layout.gutter,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: primary,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: secondary,
          ),
        ),
      ],
    );
  }
}
