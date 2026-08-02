import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:onesignal_notify/src/enum/onesignal_tags.dart';

part 'onesignal_notify.dart';

/// {@template onesignal_notify_datasource}
/// A Very Good Project created by Very Good CLI.
/// {@endtemplate}
/// A repository that fetches [OnesignalNotify] from a remote server.
/// - [logLevel] sets the log level for OneSignal.
/// - [init] initializes OneSignal with the given app ID.
/// - [enableRequestPermission] enables request permission to send notification.
/// - [disableRequestPermission] disables  permission to send notifications.
sealed class OneSignalNotifyDatasource {
  /// Set the log level for OneSignal.
  void logLevel(OSLogLevel level, {bool isDebug = false});

  /// Initialize OneSignal with the given app ID.
  void init(String appId);

  /// Enable request permission to send notifications.
  Future<bool> enableRequestPermission();

  /// Disable request permission to send notifications.
  Future<bool> disableRequestPermission();

  /// Set the notification will display handler.
  void setNotificationWillDisplayHandler({
    ValueSetter<OSNotificationWillDisplayEvent>? onWillDisplayEvent,
  });

  /// Set the notification click handler.
  void setNotificationClickHandler({
    ValueSetter<OSNotificationClickEvent>? onClickEvent,
  });

  /// Register the lowest tag.
  Future<void> registerLowestTag();

  /// Remove the lowest tag.
  Future<void> registerHighTariff();

  /// Remove the highest tag.
  Future<void> removeHighTariff();

  /// Register the highest tag.
  Future<void> removeLowestTag();

  /// Disable location data share.
  Future<void> disableLocationDataShare();

  /// This device's OneSignal id, or null before OneSignal has registered it.
  ///
  /// This is the `device_token` the PowerBill backend's `/api/subscriptions`
  /// endpoints key on. It is null on a cold start until the SDK has finished
  /// registering, so callers must handle that rather than sending an empty
  /// string (which the API answers with a `404`).
  Future<String?> deviceToken();

  bool get hasPermission;
}
