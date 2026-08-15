import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/view/responsive/dashboard_layouts.dart';
import 'package:material_ui/material_ui.dart';

/// The dashboard body, laid out for the current orientation.
///
/// ## Scrolls only when it has to
///
/// `SliverFillRemaining(hasScrollBody: false)` gives the spacers a bounded
/// height so everything centres on a normal screen, and lets the content
/// scroll once it no longer fits — which is what keeps the screen usable at
/// large accessibility font scales, where these prices grow considerably.
///
/// This sizes its child by **intrinsic height**, so every descendant has to be
/// measurable. That is why `MarqueeText` must not reintroduce the
/// `LayoutBuilder` it used to build: it made the screen unmeasurable and
/// crashed the viewport with `Null check operator used on a null value`.
class ResponsiveDashboard extends StatelessWidget {
  const ResponsiveDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      selectionControls: context.textSelectionControls,
      child: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            // Bottom inset inside the sliver rather than around it: the box
            // still fills the viewport and the column centres in what is left
            // once the frosted bar's strip is out. Around it, the content
            // would centre on the middle of the screen instead of the middle
            // of what you can see. Zero when the bar reserves its own strip.
            child: SafeArea(
              top: false,
              left: false,
              right: false,
              child: context.isPortrait
                  ? const PortraitDashboard()
                  : const LandscapeDashboard(),
            ),
          ),
        ],
      ),
    );
  }
}
