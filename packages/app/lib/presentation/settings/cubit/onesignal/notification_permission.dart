import 'package:onesignal_notify/onesignal_notify.dart';
import 'package:permission_request/permission_request.dart';

/// Getting the OS to agree to notifications.
///
/// Split out of `OnesignalCubit` because it is a different concern from
/// subscriptions: this one negotiates with the operating system and can be
/// refused, the other negotiates with the backend and can fail. The cubit had
/// grown to hold both and read as though they were one thing.
///
/// Asking for a topic implies asking for permission first — a subscription the
/// OS will never deliver is not worth recording — which is why this is called
/// on the way into a write rather than only from a settings toggle.
final class NotificationPermission {
  const NotificationPermission(this._permissions, this._oneSignal);

  final DevicePermissionDatasource _permissions;
  final OneSignalNotifyDatasource _oneSignal;

  /// Whether notifications are allowed, asking for them if they are not.
  ///
  /// Never throws: a platform channel that misbehaves reads as "not granted",
  /// which is the same path a refusal takes and needs no separate handling.
  Future<bool> ensure() async {
    try {
      if (await _permissions.checkPermission(Permission.notification)) {
        return true;
      }
      final status = await _permissions.requestPermission(
        Permission.notification,
      );
      if (!status.hasGranted) return false;
      await _oneSignal.enableRequestPermission();
      return true;
    } on Exception catch (_) {
      return false;
    }
  }
}
