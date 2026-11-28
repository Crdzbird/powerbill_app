import 'package:app/models/alerts/alert_destination.dart';
import 'package:app/models/alerts/alert_kind.dart';
import 'package:app/models/alerts/alert_tap.dart';
import 'package:app/presentation/app/push/alert_links.dart';
import 'package:app/presentation/router/powerbill_routes.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_notification/local_notification.dart';

void main() {
  late List<AlertDestination> visited;
  late AlertLinks links;

  setUp(() {
    visited = [];
    links = AlertLinks(visited.add);
  });

  test('holds a tap that arrives before the first screen', () {
    links.open(const AlertTap(AlertKind.weekly));
    expect(visited, isEmpty);

    links.ready();
    expect(visited.single.location, PowerbillRoutes.bestHours.path);
  });

  test('goes straight there once the first screen is up', () {
    links
      ..ready()
      ..open(const AlertTap(AlertKind.priceSpike, day: '2026-11-28'));

    expect(visited.single.location, PowerbillRoutes.dayTrend.path);
    expect(visited.single.extra, {'localDate': '2026-11-28'});
  });

  test('a tap on the show action of a local alert navigates too', () {
    links
      ..ready()
      ..onResponse(
        NotificationResponse(
          notificationResponseType:
              NotificationResponseType.selectedNotificationAction,
          actionId: 'show',
          payload: const AlertTap(AlertKind.cheapestWindow).payload,
        ),
      );

    expect(visited.single.location, PowerbillRoutes.bestHours.path);
  });

  test('a notification that is not an alert goes nowhere', () {
    links
      ..ready()
      ..onResponse(
        const NotificationResponse(
          notificationResponseType:
              NotificationResponseType.selectedNotification,
          payload: 'refresh',
        ),
      );

    expect(visited, isEmpty);
  });
}
