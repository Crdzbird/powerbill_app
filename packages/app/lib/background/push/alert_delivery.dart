import 'package:app/background/push/alert_channels.dart';
import 'package:app/models/alerts/alert_kind.dart';
import 'package:app/models/alerts/alert_kind_text.dart';
import 'package:app/models/alerts/alert_tap.dart';
import 'package:app/models/alerts/quiet_hours.dart';
import 'package:local_notification/local_notification.dart';
import 'package:powerbill_l10n/powerbill_l10n.dart';

/// Posts a broadcast alert that arrived as data, on its channel.
///
/// Android only: the server sends no notification there, so nothing is shown
/// unless this posts it. iOS shows the alert itself from the message.
final class AlertDelivery {
  /// Posts through [notifications].
  const factory AlertDelivery(LocalNotificationDatasource notifications) =
      AlertDelivery._;

  const AlertDelivery._(this._notifications);

  final LocalNotificationDatasource _notifications;

  /// The id a [kind] alert is posted under. One per kind, so a new one
  /// replaces the last rather than stacking under it.
  static int idFor(AlertKind kind) => 9200 + kind.index;

  /// Posts the alert [data] describes, silently when [quiet] covers [now].
  ///
  /// Anything that is not a broadcast alert is ignored. The title and body
  /// come already written in the topic's language; the kind's own name
  /// stands in for a title that did not arrive.
  Future<void> deliver(
    Map<String, dynamic> data, {
    required AppLocalizations l10n,
    required QuietHours quiet,
    required DateTime now,
  }) async {
    final tap = AlertTap.fromData(data);
    if (tap == null || !tap.kind.isBroadcast) return;
    final title = data['title'];
    final body = data['body'];
    await _notifications.show(
      id: idFor(tap.kind),
      title: title is String && title.isNotEmpty ? title : tap.kind.label(l10n),
      body: body is String ? body : '',
      payload: tap.payload,
      notificationDetails: AlertChannels.details(
        tap.kind,
        l10n,
        quiet: quiet.covers(now),
      ),
    );
  }
}
