part of 'app_group_settings.dart';

/// [AppGroupSettings] over the suite the home-screen widget already uses.
final class HomeWidgetAppGroupSettings extends AppGroupSettings {
  /// Writes into [appGroupId], the widget's own App Group by default.
  const HomeWidgetAppGroupSettings({this.appGroupId = powerbillAppGroupId});

  /// The App Group suite written to.
  final String appGroupId;

  @override
  Future<void> write(Map<String, Object> values) async {
    for (final MapEntry(:key, :value) in values.entries) {
      await HomeWidget.saveWidgetData<Object>(
        key,
        value,
        appGroupId: appGroupId,
      );
    }
  }
}
