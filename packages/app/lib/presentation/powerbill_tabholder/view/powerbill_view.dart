import 'package:app/presentation/launch/launch_lookup.dart';
import 'package:app/presentation/launch/launch_prompt_gate.dart';
import 'package:app/presentation/powerbill_tabholder/widget/powerbill_body.dart';
import 'package:app/presentation/powerbill_tabholder/widget/powerbill_nav_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:powerbill_ui/powerbill_ui.dart';

class PowerbillView extends StatelessWidget {
  const PowerbillView({
    required this._navigationShell,
    super.key,
  });
  final StatefulNavigationShell _navigationShell;

  @override
  Widget build(BuildContext context) {
    // Above the tabs and below the providers: the first place with a
    // Navigator under it that is not a screen tested in isolation.
    return LaunchPromptGate(
      lookup: launchLookup(context),
      child: Scaffold(
        // Glass shows you what is behind it, so there has to *be* something
        // behind it. Without this the Scaffold reserves the bar's strip and
        // lays the body out above it, and the blur samples an empty background
        // — the effect renders perfectly and looks like a flat grey bar.
        //
        // This is the whole glass-specific part of the layout. Screens never
        // branch on it: extendBody makes Scaffold report the bar's height as
        // the body's bottom padding, so anything that already respects system
        // insets moves out of the way on its own, and the padding is zero when
        // the effect is off.
        extendBody: GlassScope.isActiveIn(context),
        body: PowerbillBody(
          index: _navigationShell.currentIndex,
          onTap: _navigationShell.goBranch,
          child: _navigationShell,
        ),
        bottomNavigationBar: PowerbillNavBar(
          index: _navigationShell.currentIndex,
          onTap: _navigationShell.goBranch,
        ),
      ),
    );
  }
}
