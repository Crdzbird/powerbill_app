import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Driving the app at a speed someone can watch.
///
/// A test hurries: `pumpAndSettle` returns the instant the last animation
/// stops, which on a recording reads as a screen flashing past. Everything
/// here waits afterwards, in real time, because the point is to be read.
final class Tour {
  const Tour(this._tester);

  final WidgetTester _tester;

  /// Waits for the frame to be still, then gives up after [limit].
  ///
  /// `pumpAndSettle` alone throws on a screen that never settles, and this app
  /// has one: the dashboard runs a clock, so every screen with it underneath
  /// waits out the whole limit. A short one, therefore: at five seconds the
  /// recording was two thirds waiting, and a page transition is over in a
  /// third of a second anyway.
  Future<void> settle([
    Duration limit = const Duration(milliseconds: 1500),
  ]) async {
    try {
      await _tester.pumpAndSettle(
        const Duration(milliseconds: 100),
        EnginePhase.sendSemanticsUpdate,
        limit,
      );
      // `pumpAndSettle` reports a screen that never stops animating as a
      // FlutterError, and here that is a fact about the app rather than a
      // fault: the dashboard runs a clock.
      // ignore: avoid_catching_errors
    } on FlutterError {
      await _tester.pump();
    }
  }

  /// Holds the current screen for [seconds], rendering throughout.
  ///
  /// Pumped in slices rather than slept through: a still frame is what the
  /// recorder captures, and a sleep with no frames leaves the clock on the
  /// dashboard frozen mid-tour.
  Future<void> hold(int seconds) async {
    for (var i = 0; i < seconds * 10; i++) {
      await _tester.pump(const Duration(milliseconds: 100));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  }

  /// Taps the first widget showing [label], failing if there is none.
  Future<void> tapText(String label) async {
    final target = find.text(label).first;
    expect(target, findsOneWidget, reason: 'the tour expects "$label" here');
    await _tester.tap(target, warnIfMissed: false);
    await settle();
  }

  /// Taps [label], then holds without waiting for a still frame.
  ///
  /// For the last action of a tour, and only that. Switching a price alert on
  /// puts the iOS permission alert on screen, and nothing here can dismiss it:
  /// `simctl privacy` has no notifications service, and the alert belongs to
  /// the app rather than to the Flutter view. Waiting for the frame behind it
  /// to settle is what wedges the run, so this does not wait.
  Future<void> tapAndLeave(String label, int seconds) async {
    final target = find.text(label).first;
    expect(target, findsOneWidget, reason: 'the tour expects "$label" here');
    await _tester.tap(target, warnIfMissed: false);
    await hold(seconds);
  }

  /// Taps [label] if it happens to be on screen, and shrugs if it is not.
  ///
  /// For the first-launch questions. They appear on a fresh install and not on
  /// a second run, and the tour has to survive both without a branch in the
  /// script that says which kind of run this is.
  Future<bool> tapIfPresent(String label) async {
    final target = find.text(label);
    if (target.evaluate().isEmpty) return false;
    await _tester.tap(target.first, warnIfMissed: false);
    await settle();
    return true;
  }

  /// Taps [target], failing if it is not on screen.
  ///
  /// For the things a tour has to reach that carry no text of their own: the
  /// dashboard's animation is the way through to the chart, and all it offers
  /// a finder is its own type.
  Future<void> tapWidget(Finder target, String what) async {
    expect(target, findsWidgets, reason: 'the tour expects $what here');
    await _tester.tap(target.first, warnIfMissed: false);
    await settle();
  }

  /// Taps [icon], failing if it is not on screen.
  Future<void> tapIcon(IconData icon) async {
    final target = find.byIcon(icon).first;
    expect(target, findsOneWidget, reason: 'the tour expects $icon here');
    await _tester.tap(target, warnIfMissed: false);
    await settle();
  }

  /// Drags the first scrollable by [delta], negative for further down.
  ///
  /// Slowly, over a second: `drag` moves in one jump and the recording shows a
  /// list teleporting rather than scrolling.
  Future<void> scroll(double delta) async {
    await _tester.timedDrag(
      find.byType(Scrollable).first,
      Offset(0, delta),
      const Duration(seconds: 1),
    );
    await settle();
  }

  /// Scrolls until [label] is on screen.
  ///
  /// [scrollable] picks which one to move on a screen with more than one, and
  /// the axis comes from the scrollable itself. Best hours needs it: the loads
  /// are a horizontal list inside a vertical page, there has never been room
  /// for all five, and the last of them is off the right edge until something
  /// scrolls it in.
  /// The target is deliberately not narrowed with `.first`. This polls the
  /// finder until it hits, and `.first` on a finder matching nothing throws
  /// rather than reporting nothing, so narrowing it here turns "not scrolled
  /// into view yet", the normal state on the first pass, into a crash.
  Future<void> scrollTo(String label, {Finder? scrollable}) async {
    await _tester.scrollUntilVisible(
      find.text(label),
      200,
      scrollable: scrollable ?? find.byType(Scrollable).first,
    );
    await settle();
  }

  /// The scrollable [label] sits inside, for [scrollTo].
  Finder rowHolding(String label) => find
      .ancestor(of: find.text(label), matching: find.byType(Scrollable))
      .first;

  /// Goes back, whichever affordance the screen offers.
  ///
  /// Not `pageBack`, which looks for a `CupertinoNavigationBarBackButton` and
  /// finds none: the shared bar puts a Material [BackButton] inside the
  /// Cupertino one, and History supplies a chevron of its own.
  Future<void> back() async {
    if (await _stepBack()) return;
    fail('the tour found nothing to go back with');
  }

  /// Dismisses a modal sheet by tapping the barrier above it.
  ///
  /// Not [back]: a sheet offers no back affordance, so the tour would look
  /// for one, find none and fail. The barrier is whatever is left of the
  /// screen above the sheet, and these sheets leave a strip of it.
  Future<void> dismissSheet() async {
    await _tester.tapAt(const Offset(20, 20));
    await settle();
  }

  /// Goes back until [icon] is on screen.
  ///
  /// The way home from anywhere. Tapping a tab that is already selected does
  /// not pop the branch under it, so a screen pushed from the dashboard is
  /// still there when the dashboard's tab is tapped, and the tour reaches for
  /// something that went with it. How many pushes are on the stack is not
  /// always known either: the calendar opens a day only where that day
  /// published prices.
  Future<void> backUntilIcon(IconData icon, {int limit = 3}) async {
    for (var i = 0; i <= limit; i++) {
      if (find.byIcon(icon).evaluate().isNotEmpty) return;
      if (!await _stepBack()) break;
    }
    expect(
      find.byIcon(icon),
      findsWidgets,
      reason: 'the tour could not get back to $icon',
    );
  }

  /// Presses whichever back affordance the screen offers, if it offers one.
  Future<bool> _stepBack() async {
    for (final candidate in [
      find.byType(BackButton),
      find.byIcon(Icons.chevron_left),
    ]) {
      if (candidate.evaluate().isEmpty) continue;
      await _tester.tap(candidate.first, warnIfMissed: false);
      await settle();
      return true;
    }
    return false;
  }
}
