import 'package:fcm_notify/fcm_notify.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('records what it is subscribed to', () async {
    final fcm = MemoryFcmNotify();
    await fcm.subscribe('alerts.price_spike.ree_pvpc.en');
    await fcm.subscribe('alerts.cheapest_hour.ree_pvpc.en');
    await fcm.unsubscribe('alerts.price_spike.ree_pvpc.en');
    expect(fcm.topics, {'alerts.cheapest_hour.ree_pvpc.en'});
  });

  test('hands delivered messages to foreground listeners', () async {
    final fcm = MemoryFcmNotify();
    final next = fcm.foreground.first;
    fcm.deliver(const RemoteMessage(data: {'kind': 'price_spike'}));
    expect((await next).data['kind'], 'price_spike');
  });
}
