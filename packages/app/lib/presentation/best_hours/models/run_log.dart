import 'package:app/presentation/best_hours/models/appliance_run.dart';
import 'package:decimal/decimal.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:local_preferences/local_preferences.dart';

/// Where the runs are kept, newest first.
extension RunLog on PreferencesDataSource {
  /// How many are remembered.
  ///
  /// A cap rather than none, because this is a list in a preference file and
  /// somebody who keeps the app for three years should not be carrying a
  /// thousand entries to render one month. High enough that no month of real
  /// use reaches it, which is the only period the app ever totals.
  static const int maximum = 200;

  /// Every run still remembered. Unreadable entries are skipped.
  List<ApplianceRun> get runs => [
    for (final stored in read<List<String>>(_key) ?? const <String>[])
      ?ApplianceRun.parse(stored),
  ];

  /// Records [run] and returns the list afterwards.
  ///
  /// The oldest fall off the end rather than the newest being refused. What
  /// somebody did this morning matters more than what they did in April, and
  /// a log that silently stopped recording would be worse than one that
  /// forgets slowly.
  Future<List<ApplianceRun>> addRun(ApplianceRun run) async {
    final kept = [run, ...runs].take(maximum).toList();
    await write<List<String>>(
      _key,
      value: [for (final it in kept) it.toJson()],
    );
    return kept;
  }

  static String get _key => PreferencesEnum.applianceRuns.cachedName;
}

/// What a list of runs adds up to.
extension RunTotals on List<ApplianceRun> {
  /// The runs belonging to the month [day] falls in, e.g. `2026-08-18`.
  List<ApplianceRun> inMonthOf(String day) {
    if (day.length < 7) return const [];
    final month = day.substring(0, 7);
    return [
      for (final run in this)
        if (run.inMonth(month)) run,
    ];
  }

  /// The runs on or after [from], e.g. `2026-08-12`.
  ///
  /// A plain string comparison, like every other date question in this app:
  /// the tariff day is a date rather than a moment, and comparing it as one
  /// needs no calendar and no zone.
  List<ApplianceRun> since(String from) => [
    for (final run in this)
      if (run.localDate.compareTo(from) >= 0) run,
  ];

  /// How many days in a row up to and including [day] have a run on them.
  ///
  /// The streak somebody is actually keeping. It stops at the first day with
  /// nothing, so a week off resets it rather than quietly counting the days
  /// either side as one run.
  int streakEndingOn(String day) {
    final days = {for (final run in this) run.localDate};
    var streak = 0;
    var cursor = day;
    while (days.contains(cursor)) {
      streak += 1;
      cursor = cursor.plusDays(-1);
    }
    return streak;
  }

  /// What these cost, all in.
  Decimal get cost => fold(Decimal.zero, (total, run) => total + run.cost);

  /// What running them at the worst slot of each day would have added.
  ///
  /// Never presented as money in a pocket. It is the difference between the
  /// slot that was used and the dearest one of the same length that day, which
  /// is a comparison, not a refund.
  Decimal get saved => fold(Decimal.zero, (total, run) => total + run.saved);
}
