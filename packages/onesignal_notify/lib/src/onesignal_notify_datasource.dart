import 'package:onesignal_flutter/onesignal_flutter.dart';

part 'onesignal_notify.dart';

/// {@template onesignal_notify_datasource}
/// A Very Good Project created by Very Good CLI.
/// {@endtemplate}
/// A repository that fetches [OnesignalNotify] from a remote server.
/// - [logLevel] sets the log level for OneSignal.
/// - [init] initializes OneSignal with the given app ID.
/// - [enableRequestPermission] enables request permission to send notifications.
/// - [disableRequestPermission] disables request permission to send notifications.
sealed class OneSignalNotifyDatasource {
  /// Set the log level for OneSignal.
  void logLevel(OSLogLevel level);

  /// Initialize OneSignal with the given app ID.
  void init(String appId) => OneSignal.initialize(appId);

  /// Enable request permission to send notifications.
  void enableRequestPermission();

  /// Disable request permission to send notifications.
  void disableRequestPermission();
}
