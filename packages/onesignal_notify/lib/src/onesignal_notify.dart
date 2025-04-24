part of 'onesignal_notify_datasource.dart';

/// Class that implements the [OneSignalNotifyDatasource] interface.
final class OnesignalNotify extends OneSignalNotifyDatasource {
  @override
  void logLevel(OSLogLevel level) => OneSignal.Debug.setLogLevel(level);

  /// Initialize OneSignal with the given app ID.
  @override
  void init(String appId) => OneSignal.initialize(appId);

  @override
  void enableRequestPermission() =>
      OneSignal.Notifications.requestPermission(true);

  @override
  void disableRequestPermission() =>
      OneSignal.Notifications.requestPermission(false);
}
