import 'package:app/main_development.dart' as app;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';

import 'tour.dart';

/// The walkthrough attached to App Review, driven rather than tapped by hand.
///
/// It is a recording script, not a test: it asserts only enough to fail loudly
/// when a screen it means to show is not there, because a video of the wrong
/// screens is worse than no video. `make video` records the simulator while
/// this runs.
///
/// Scripted because it will be re-recorded. The 4.2 answer is still being
/// built, and every time a screen changes the video is stale; doing this by
/// hand means an uneven tour that nobody wants to redo.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('what the app does, in the order a reviewer should see it', (
    tester,
  ) async {
    final tour = Tour(tester);
    await app.main();
    await tour.settle();

    // 0. The two questions a fresh install asks, answered rather than skipped:
    // a reviewer should see that nothing is counted until someone says yes.
    // Absent on a second run against the same container, hence tapIfPresent.
    await tour.hold(6);
    if (await tour.tapIfPresent('No thanks')) await tour.hold(4);
    if (await tour.tapIfPresent('Not now')) await tour.hold(2);

    // 1. Today's price, and whether it is cheap. The screen the reviewer saw
    // last time and read as a web page.
    await tour.hold(5);

    // 2. The cheapest window to run something in, which is the answer a price
    // on its own does not give.
    await tour.tapText('Best hours');
    await tour.hold(6);

    // 3. The regulated tariff against the wholesale market.
    await tour.tapText('Compare');
    await tour.hold(6);

    // 4. Ten days of published prices. This was empty at the last submission.
    await tour.tapText('PowerBill');
    await tour.tapIcon(Icons.calendar_month);
    await tour.hold(7);
    await tour.back();

    // 5. What the app claims to do, so the claims can be checked against 1-4.
    await tour.tapIcon(Icons.settings);
    await tour.tapText('Features');
    await tour.hold(8);
    await tour.scroll(-600);
    await tour.hold(6);
    await tour.back();

    // 6. The price alerts, worked out on the device from the day above.
    //
    // Last, and it has to be last. Switching one on asks iOS for permission,
    // and that alert cannot be answered from here: `simctl privacy` has no
    // notifications service, and the alert is the app's own modal rather than
    // anything in the Flutter view. So this is where the tour stops, on
    // purpose, with the ask on screen — which is the right place for a
    // reviewer to stop watching anyway.
    await tour.scrollTo('Cheapest hour');
    await tour.hold(5);
    await tour.tapAndLeave('Cheapest hour', 6);
  });
}
