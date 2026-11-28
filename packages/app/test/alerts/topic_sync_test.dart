import 'package:app/background/push/topic_sync.dart';
import 'package:fcm_notify/fcm_notify.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';

void main() {
  late MemoryFcmNotify fcm;
  late MemoryPreferences preferences;
  late TopicSync sync;

  setUp(() {
    fcm = MemoryFcmNotify();
    preferences = MemoryPreferences();
    sync = TopicSync(fcm, preferences);
  });

  test('subscribes to what is wanted and remembers it', () async {
    await sync.sync({'alerts.price_spike.ree_pvpc.en'});

    expect(fcm.topics, {'alerts.price_spike.ree_pvpc.en'});
    expect(sync.synced, {'alerts.price_spike.ree_pvpc.en'});
  });

  test('sends only the difference from what was last synced', () async {
    await sync.sync({'a', 'b'});
    fcm.topics.clear();

    await sync.sync({'b', 'c'});

    expect(fcm.topics, {'c'}, reason: 'b was synced already, so not resent');
    expect(sync.synced, {'b', 'c'});
  });

  test('unsubscribes from what is no longer wanted', () async {
    await sync.sync({'a', 'b'});
    await sync.sync({'b'});

    expect(fcm.topics, {'b'});
    expect(sync.synced, {'b'});
  });

  test('a failed subscribe is left out, and tried again next time', () async {
    fcm.failing = 'b';
    await sync.sync({'a', 'b'});
    expect(sync.synced, {'a'});

    fcm.failing = null;
    await sync.sync({'a', 'b'});
    expect(sync.synced, {'a', 'b'});
    expect(fcm.topics, {'a', 'b'});
  });

  test('a failed unsubscribe stays synced, and is tried again', () async {
    await sync.sync({'a'});
    fcm.failing = 'a';
    await sync.sync({});
    expect(sync.synced, {'a'});

    fcm.failing = null;
    await sync.sync({});
    expect(sync.synced, isEmpty);
    expect(fcm.topics, isEmpty);
  });

  test('runs asked for together finish in order', () async {
    await Future.wait([
      sync.sync({'a'}),
      sync.sync({'b'}),
      sync.sync({'c'}),
    ]);

    expect(fcm.topics, {'c'});
    expect(sync.synced, {'c'});
  });
}
