import 'package:app/models/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

/// A [CustomScrollView] whose content stops growing past a readable width.
///
/// Cards and list rows stretched edge to edge look fine on a portrait phone
/// and badly wrong on a tablet or a landscape phone, where a single line of
/// text can run the full 900-odd logical pixels. Capping the cross axis and
/// centring keeps line length readable in every orientation without needing a
/// separate landscape layout.
///
/// The cap only ever *removes* width, so nothing changes on a portrait phone.
class AdaptiveScrollView extends StatelessWidget {
  const AdaptiveScrollView({
    required List<Widget> slivers,
    super.key,
    ScrollController? controller,
    double? maxContentWidth,
    EdgeInsets padding = EdgeInsets.zero,
  }) : _slivers = slivers,
       _controller = controller,
       _maxContentWidth = maxContentWidth,
       _padding = padding;

  final List<Widget> _slivers;
  final ScrollController? _controller;

  /// Overrides the width class's own cap. Null means "use the token", which
  /// is no cap at all on a phone and [PowerbillLayout.readableWidth] above it.
  final double? _maxContentWidth;
  final EdgeInsets _padding;

  @override
  Widget build(BuildContext context) {
    final maxWidth =
        _maxContentWidth ?? context.layout.contentMaxWidth ?? double.infinity;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: CustomScrollView(
          controller: _controller,
          // Always scrollable so pull-to-refresh still works on a short
          // landscape screen where the content happens to fit.
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            if (_padding == EdgeInsets.zero)
              ..._slivers
            else
              SliverPadding(
                padding: _padding,
                sliver: SliverMainAxisGroup(slivers: _slivers),
              ),
          ],
        ),
      ),
    );
  }
}
