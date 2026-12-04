import 'package:app/models/extensions/taxed_window.dart';
import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_run.dart';
import 'package:app/presentation/best_hours/models/run_log.dart';
import 'package:bloc/bloc.dart';
import 'package:decimal/decimal.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// The runs somebody has recorded.
///
/// Separate from Best hours because it outlives every fetch: what was run last
/// week is still true on a day the prices fail to load, and a failed fetch
/// should not blank a month of somebody's own history.
final class RunsCubit extends Cubit<List<ApplianceRun>> {
  RunsCubit(this._preferences) : super(_preferences.runs);

  final PreferencesDataSource _preferences;

  /// Records that [appliance] was run in [window], and what that came to.
  ///
  /// [saving] is what the day's worst slot of the same length would have added
  /// on top, worked out by the screen that was already showing it. Null means
  /// there was nothing to compare against, which is recorded as no saving
  /// rather than as an unknown: a month total cannot hold a maybe.
  Future<void> record({
    required Appliance appliance,
    required PriceWindow window,
    required Decimal? saving,
  }) async {
    final run = ApplianceRun(
      name: appliance.name,
      preset: appliance.preset,
      startsAt: window.startsAt,
      cost: window.costWithTaxFor(appliance.watts),
      saved: saving ?? Decimal.zero,
      localDate: window.localDate,
    );
    emit(await _preferences.addRun(run));
  }

  /// Whether [window] has already been recorded for [appliance].
  ///
  /// So the button can say so rather than letting the same wash be counted
  /// four times by somebody checking the screen four times.
  bool has({required Appliance appliance, required PriceWindow window}) =>
      state.any(
        (run) =>
            run.startsAt == window.startsAt &&
            run.preset == appliance.preset &&
            run.name == appliance.name,
      );
}
