import 'package:app/models/alerts/quiet_hours.dart';
import 'package:local_preferences/local_preferences.dart';

/// Keeping [QuietHours] in preferences, under the names the iOS notification
/// extension also reads from the App Group.
extension QuietHoursStore on PreferencesDataSource {
  /// Whether quiet hours are on.
  static const String enabledKey = 'quiet_hours_enabled';

  /// Where the window opens, in minutes since local midnight.
  static const String startKey = 'quiet_hours_start';

  /// Where the window closes, in minutes since local midnight.
  static const String endKey = 'quiet_hours_end';

  /// [hours] as the three values stored, by key.
  static Map<String, Object> entries(QuietHours hours) => {
    enabledKey: hours.enabled,
    startKey: hours.start,
    endKey: hours.end,
  };

  /// What is stored, or the default window switched off.
  QuietHours get quietHours => QuietHours(
    enabled: read<bool>(enabledKey) ?? false,
    start: read<int>(startKey) ?? QuietHours.defaultStart,
    end: read<int>(endKey) ?? QuietHours.defaultEnd,
  );

  /// Stores [hours].
  Future<void> setQuietHours(QuietHours hours) async {
    await write<bool>(enabledKey, value: hours.enabled);
    await write<int>(startKey, value: hours.start);
    await write<int>(endKey, value: hours.end);
  }
}
