import 'package:home_widget/home_widget.dart';
import 'package:local_home_widget/src/home_widget_publisher.dart';

part 'home_widget_app_group_settings.dart';
part 'memory_app_group_settings.dart';

/// Settings mirrored into the App Group, for native code that runs without
/// the app.
///
/// The iOS notification extension decides how loud an alert is before the app
/// wakes, so anything it needs has to be in the shared suite rather than only
/// in the app's own preferences.
sealed class AppGroupSettings {
  const AppGroupSettings();

  /// Writes each of [values] under its key. Only `bool`, `int` and `String`.
  Future<void> write(Map<String, Object> values);
}
