import 'package:fcm_notify/fcm_notify.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

final class _Messaging extends Mock implements FirebaseMessaging {}

void main() {
  late _Messaging messaging;

  setUp(() {
    messaging = _Messaging();
    when(() => messaging.setAutoInitEnabled(any())).thenAnswer((_) async {});
    when(() => messaging.subscribeToTopic(any())).thenAnswer((_) async {});
  });

  test('turns auto-init on before it subscribes', () async {
    await FcmNotify(messaging: messaging).subscribe('alerts.price_spike.es');

    verifyInOrder([
      () => messaging.setAutoInitEnabled(true),
      () => messaging.subscribeToTopic('alerts.price_spike.es'),
    ]);
  });
}
