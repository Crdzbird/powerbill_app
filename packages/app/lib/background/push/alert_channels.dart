import 'package:app/models/alerts/alert_kind.dart';
import 'package:app/models/alerts/alert_kind_text.dart';
import 'package:local_notification/local_notification.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// The notification channels alerts are posted on, and how each is posted.
abstract final class AlertChannels {
  /// The one action every alert carries, opening the screen it is about.
  static const String showAction = 'show';

  /// The small icon: the white silhouette Android needs in the status bar.
  ///
  /// Not the launcher icon. Android draws a small icon from its alpha alone,
  /// so a full-colour launcher icon came out as a solid white square.
  static const String icon = '@drawable/ic_notification';

  /// The channel a [kind] alert goes on: its own, or the silent one when it
  /// lands in quiet hours.
  static String idFor(AlertKind kind, {required bool quiet}) =>
      quiet ? AlertKind.quietChannelId : kind.channelId;

  /// Every channel, named in the reader's language: one per kind, and the
  /// quiet one, which neither rings nor vibrates.
  static List<AndroidNotificationChannel> all(AppLocalizations l10n) => [
    for (final kind in AlertKind.values)
      AndroidNotificationChannel(
        kind.channelId,
        kind.label(l10n),
        importance: Importance.high,
      ),
    AndroidNotificationChannel(
      AlertKind.quietChannelId,
      l10n.quietHoursTitle,
      importance: Importance.low,
      playSound: false,
      enableVibration: false,
    ),
  ];

  /// How to post a [kind] alert, quietly when [quiet].
  ///
  /// On iOS the category is the kind's own either way. The category carries
  /// the action, and quiet is a matter of interruption level, not of a
  /// separate category.
  static NotificationDetails details(
    AlertKind kind,
    AppLocalizations l10n, {
    required bool quiet,
  }) => NotificationDetails(
    android: AndroidNotificationDetails(
      idFor(kind, quiet: quiet),
      quiet ? l10n.quietHoursTitle : kind.label(l10n),
      importance: quiet ? Importance.low : Importance.high,
      priority: quiet ? Priority.low : Priority.high,
      playSound: !quiet,
      enableVibration: !quiet,
      icon: icon,
      actions: [
        AndroidNotificationAction(
          showAction,
          l10n.notificationShow,
          showsUserInterface: true,
        ),
      ],
    ),
    iOS: DarwinNotificationDetails(
      categoryIdentifier: kind.channelId,
      threadIdentifier: kind.wire,
      presentSound: !quiet,
      interruptionLevel: quiet
          ? InterruptionLevel.passive
          : InterruptionLevel.active,
    ),
  );
}
