import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/presentation/dashboard/cubit/tomorrow/tomorrow_scope.dart';
import 'package:app/presentation/dashboard/view/responsive/landscape_dashboard.dart';
import 'package:app/presentation/dashboard/view/responsive/portrait_dashboard.dart';
import 'package:app/presentation/dashboard/view/responsive/tablet_dashboard.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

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
///
/// The bottom inset goes inside the sliver rather than around it, so the box
/// still fills the viewport and the column centres in what is left once the
/// frosted bar's strip is out. Around it, the content would centre on the
/// middle of the screen instead of the middle of what you can see. Zero when
/// the bar reserves its own strip.
class ResponsiveDashboard extends StatelessWidget {
  const ResponsiveDashboard({super.key});

  /// Whether this is a tablet rather than a phone held sideways.
  ///
  /// Width alone does not answer it. `PowerbillBreakpoint` calls a landscape
  /// phone a tablet, which is right for the navigation rail and wrong here:
  /// 844 points across with 390 down is two columns of a screen with no
  /// height to spend in either. The height is what separates the two, and 500
  /// sits above every phone's landscape height and below every tablet's
  /// shortest.
  ///
  /// Every layout carries the day's curve now. What a tablet buys is room to
  /// put the hourly detail beside it rather than a tap away.
  bool _isTablet(BuildContext context) =>
      context.breakpoint.usesNavigationRail && context.height >= 500;

  Widget _body(BuildContext context) {
    if (_isTablet(context)) return const TabletDashboard();
    return context.isPortrait
        ? const PortraitDashboard()
        : const LandscapeDashboard();
  }

  @override
  Widget build(BuildContext context) {
    return TomorrowScope(
      child: SelectionArea(
        selectionControls: context.textSelectionControls,
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: SafeArea(
                top: false,
                left: false,
                right: false,
                child: _body(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
