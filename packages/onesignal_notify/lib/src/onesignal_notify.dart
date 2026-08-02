part of 'onesignal_notify_datasource.dart';

/// Class that implements the [OneSignalNotifyDatasource] interface.
final class OnesignalNotify extends OneSignalNotifyDatasource {
  @override
  void logLevel(OSLogLevel level, {bool isDebug = false}) {
    if (isDebug) unawaited(OneSignal.Debug.setLogLevel(level));
  }

  /// Initialize OneSignal with the given app ID.
  @override
  void init(String appId) => OneSignal.initialize(appId);

  @override
  Future<bool> enableRequestPermission() =>
      OneSignal.Notifications.requestPermission(true);

  @override
  Future<bool> disableRequestPermission() =>
      OneSignal.Notifications.requestPermission(false);

  @override
  void setNotificationClickHandler({
    ValueSetter<OSNotificationClickEvent>? onClickEvent,
  }) {
    OneSignal.Notifications.addClickListener(
      (event) => onClickEvent?.call(event),
    );
  }

  @override
  void setNotificationWillDisplayHandler({
    ValueSetter<OSNotificationWillDisplayEvent>? onWillDisplayEvent,
  }) {
    OneSignal.Notifications.addForegroundWillDisplayListener(
      (event) => onWillDisplayEvent?.call(event),
    );
  }

  @override
  Future<void> registerLowestTag() async {
    final result = await OneSignal.User.getTags();
    if (result.containsKey(OneSignalTags.lowest.tag)) return;
    await OneSignal.User.addTags({OneSignalTags.lowest.tag: true});
  }

  @override
  Future<void> removeLowestTag() =>
      OneSignal.User.removeTag(OneSignalTags.lowest.tag);

  @override
  Future<void> registerHighTariff() async {
    final result = await OneSignal.User.getTags();
    if (result.containsKey(OneSignalTags.highest.tag)) return;
    await OneSignal.User.addTags({OneSignalTags.highest.tag: true});
  }

  @override
  Future<void> disableLocationDataShare() =>
      OneSignal.Location.setShared(false);

  @override
  Future<void> removeHighTariff() =>
      OneSignal.User.removeTag(OneSignalTags.highest.tag);

  @override
  Future<String?> deviceToken() => OneSignal.User.getOnesignalId();

  @override
  bool get hasPermission => OneSignal.Notifications.permission;
}
