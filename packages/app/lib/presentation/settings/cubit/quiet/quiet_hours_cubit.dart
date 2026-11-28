import 'package:app/models/alerts/quiet_hours.dart';
import 'package:app/models/alerts/quiet_hours_store.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_home_widget/local_home_widget.dart';
import 'package:local_preferences/local_preferences.dart';

/// The window in which alerts arrive silently.
///
/// Kept in preferences for the app and its background handler, and mirrored
/// into the App Group for the iOS notification extension, which decides how
/// loud a push is before the app has woken.
final class QuietHoursCubit extends Cubit<QuietHours> {
  /// Reads the stored window, and mirrors every change into the App Group.
  QuietHoursCubit(this._preferences, this._appGroup)
    : super(_preferences.quietHours);

  final PreferencesDataSource _preferences;
  final AppGroupSettings _appGroup;

  /// Turns quiet hours on or off.
  Future<void> changeEnabled({required bool enabled}) =>
      _store(state.copyWith(enabled: enabled));

  /// Moves where the window opens, in minutes since local midnight.
  Future<void> changeStart(int minutes) =>
      _store(state.copyWith(start: minutes));

  /// Moves where the window closes, in minutes since local midnight.
  Future<void> changeEnd(int minutes) => _store(state.copyWith(end: minutes));

  Future<void> _store(QuietHours next) async {
    if (next == state) return;
    emit(next);
    await _preferences.setQuietHours(next);
    try {
      await _appGroup.write(QuietHoursStore.entries(next));
    } on Object {
      return;
    }
  }
}
