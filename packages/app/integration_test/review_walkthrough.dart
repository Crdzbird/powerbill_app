import 'package:app/main_development.dart' as app;
import 'package:app/presentation/dashboard/widget_builder/day_chart_builder.dart';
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
///
/// The order is an argument, not a menu. Each screen answers the objection
/// that the last one leaves open: a price is only a number, so here is what to
/// do about it; a recommendation is only a claim, so here is the tariff it
/// came from; a day is only today, so here is the month behind it.
///
/// Navigation between sections is by tab rather than by back button. Half of
/// these screens are pushed and half replace the branch, and a tab is the one
/// affordance that means the same thing from either.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('what the app does, in the order a reviewer should see it', (
    tester,
  ) async {
    final tour = Tour(tester);
    await app.main();
    await tour.settle();

    // 0. The one question a fresh install asks, answered rather than skipped:
    // a reviewer should see that nothing is counted until someone says yes.
    // Absent on a second run against the same container, hence tapIfPresent.
    //
    // The haptic offer is still handled here even though a first run no longer
    // makes it. It is put on the next launch instead, and this tour runs
    // against whatever container it is given.
    await tour.hold(6);
    if (await tour.tapIfPresent('No thanks')) await tour.hold(4);
    if (await tour.tapIfPresent('Not now')) await tour.hold(2);

    // 1. Today's price, and whether it is cheap. The screen the reviewer saw
    // last time and read as a web page.
    await tour.hold(5);

    // 2. Every interval of the day with tax and without, on a sheet over the
    // curve. The curve on the dashboard is the way through, and carries no
    // text.
    await tour.tapWidget(find.byType(DayChartBuilder), 'the day chart');
    await tour.hold(7);
    // The sheet has no back button, so the tour taps the barrier above it.
    await tour.dismissSheet();

    // 3. The cheapest window to run something in, which is the answer a price
    // on its own does not give. Three loads, because the window moves with the
    // load: the point is that this is computed here and not published
    // anywhere.
    await tour.tapText('Best hours');
    await tour.hold(6);
    await tour.tapText('Dishwasher');
    await tour.hold(5);
    // The loads are a horizontal list and the car is off the right edge, so it
    // has to be scrolled in before it can be tapped. Worth showing anyway:
    // a reviewer should see that the row goes on past what fits.
    await tour.scrollTo(
      'Electric car',
      scrollable: tour.rowHolding('Dishwasher'),
    );
    await tour.hold(2);
    // Bringing the chip into view also scrolls the page, which leaves the row
    // under the translucent bar, where a tap lands on the bar instead.
    await tour.scroll(600);
    await tour.tapText('Electric car');
    await tour.hold(5);

    // 4. And the one load whose hours do not have to be in a row. A car
    // stopped halfway through a charge is halfway charged, so the planner
    // solves a different problem to the one above it.
    await tour.tapText('Plan a charge');
    await tour.hold(8);

    // 5. The regulated tariff against the wholesale market, which is where the
    // recommendation above got its numbers.
    await tour.tapText('Compare');
    await tour.hold(8);

    // 6. Every published day, and one of them opened. This screen returned
    // nothing at the last submission.
    await tour.tapText('PowerBill');
    await tour.tapIcon(Icons.calendar_month);
    await tour.hold(7);
    // A day early in the month, which the published window reaches for most of
    // it. On a day it does not, the cell is not tappable and the tour simply
    // stays on the calendar, which is still the screen being shown.
    await tour.tapIfPresent('9');
    await tour.hold(6);
    await tour.backUntilIcon(Icons.settings);

    // 7. What the app claims to do, so the claims can be checked against the
    // screens above rather than taken on trust.
    await tour.tapIcon(Icons.settings);
    await tour.tapText('Features');
    await tour.hold(8);
    await tour.scroll(-600);
    await tour.hold(6);
    await tour.back();

    // 8. Which published series the prices come from. Spain has two, and the
    // app does not quietly pick one.
    await tour.tapText('PVPC series');
    await tour.hold(6);
    await tour.back();

    // 9. The price alerts, worked out on the device from the day above.
    //
    // Last, and it has to be last. Switching one on asks iOS for permission,
    // and that alert cannot be answered from here: `simctl privacy` has no
    // notifications service, and the alert is the app's own modal rather than
    // anything in the Flutter view. So this is where the tour stops, on
    // purpose, with the ask on screen, which is the right place for a reviewer
    // to stop watching anyway.
    await tour.scrollTo('Cheapest hour');
    await tour.hold(5);
    await tour.tapAndLeave('Cheapest hour', 6);
  });
}
