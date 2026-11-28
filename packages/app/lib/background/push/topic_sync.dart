import 'package:app/models/alerts/topic_diff.dart';
import 'package:fcm_notify/fcm_notify.dart';
import 'package:local_preferences/local_preferences.dart';

/// Keeps this device's topic subscriptions in line with what it wants.
///
/// The set last synced is kept in preferences, so each run sends only the
/// difference, and a topic whose call failed is left out of it and tried
/// again on the next run rather than assumed done.
final class TopicSync {
  /// Syncs through [fcm], remembering the result in [preferences].
  factory TopicSync(
    FcmNotifyDatasource fcm,
    PreferencesDataSource preferences,
  ) = TopicSync._;

  TopicSync._(this._fcm, this._preferences);

  /// Where the set last synced is kept.
  static const String syncedKey = 'push_topics_synced';

  final FcmNotifyDatasource _fcm;
  final PreferencesDataSource _preferences;

  /// The run in progress, so a second one waits for it instead of racing.
  Future<void> _running = Future<void>.value();

  /// The topics this device was last subscribed to.
  Set<String> get synced => {...?_preferences.read<List<String>>(syncedKey)};

  /// Subscribes to [desired] and unsubscribes from everything else synced.
  ///
  /// Never throws. Runs one after another in the order they were asked for.
  Future<void> sync(Set<String> desired) =>
      _running = _running.then((_) => _apply(desired));

  Future<void> _apply(Set<String> desired) async {
    final now = synced;
    final diff = TopicDiff(synced: now, desired: desired);
    if (diff.isEmpty) return;
    for (final topic in diff.unsubscribe) {
      if (await _done(() => _fcm.unsubscribe(topic))) now.remove(topic);
    }
    for (final topic in diff.subscribe) {
      if (await _done(() => _fcm.subscribe(topic))) now.add(topic);
    }
    await _done(
      () => _preferences.write<List<String>>(
        syncedKey,
        value: now.toList()..sort(),
      ),
    );
  }

  /// Whether [call] completed. iOS refuses topics until APNs has answered,
  /// and a phone may be offline, so a failure is expected and retried later.
  Future<bool> _done(Future<void> Function() call) async {
    try {
      await call();
      return true;
    } on Object {
      return false;
    }
  }
}
