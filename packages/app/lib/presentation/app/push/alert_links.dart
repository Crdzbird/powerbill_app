import 'dart:async';

import 'package:app/models/alerts/alert_destination.dart';
import 'package:app/models/alerts/alert_tap.dart';
import 'package:fcm_notify/fcm_notify.dart';
import 'package:local_notification/local_notification.dart';

/// Takes a tapped alert to its screen, whichever way the tap came in.
///
/// Three ways in: a push that launched the app, a push tapped while it was in
/// the background, and a local notification, including its `show` button.
/// A tap that arrives before the first screen is up is held until [ready].
final class AlertLinks {
  /// Navigates with [navigate] once [ready] has been called.
  factory AlertLinks(void Function(AlertDestination) navigate) = AlertLinks._;

  AlertLinks._(this._navigate);

  final void Function(AlertDestination) _navigate;
  StreamSubscription<RemoteMessage>? _opened;
  AlertDestination? _pending;
  bool _ready = false;

  /// Goes where [tap] belongs, now or once [ready]. Null does nothing.
  void open(AlertTap? tap) {
    if (tap == null) return;
    final destination = AlertDestination.of(tap);
    if (!_ready) {
      _pending = destination;
      return;
    }
    _navigate(destination);
  }

  /// Handles a tap on a local notification or on one of its actions.
  void onResponse(NotificationResponse response) =>
      open(AlertTap.fromPayload(response.payload));

  /// Says the first screen is up, and goes to whatever tap was waiting.
  void ready() {
    if (_ready) return;
    _ready = true;
    final pending = _pending;
    _pending = null;
    if (pending != null) _navigate(pending);
  }

  /// Picks up a tap that launched the app, and listens for later ones.
  Future<void> listen(
    FcmNotifyDatasource fcm,
    LocalNotificationDatasource notifications,
  ) async {
    _opened ??= fcm.opened.listen((message) {
      open(AlertTap.fromData(message.data));
    });
    open(AlertTap.fromData((await fcm.initialMessage())?.data));
    open(AlertTap.fromPayload(await notifications.launchPayload()));
  }

  /// Stops listening.
  Future<void> close() async => await _opened?.cancel();
}
