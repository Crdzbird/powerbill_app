part of 'fcm_notify_datasource.dart';

/// An in-memory [FcmNotifyDatasource], for tests and for builds without
/// Firebase.
///
/// Records the topics it is subscribed to and lets a test push messages
/// through [deliver] and [open].
final class MemoryFcmNotify extends FcmNotifyDatasource {
  /// Starts with nothing subscribed. [granted] is what permission answers.
  MemoryFcmNotify({this.granted = true, this.launchedBy, this.failing});

  /// What [requestPermission] answers.
  bool granted;

  /// What [initialMessage] answers.
  RemoteMessage? launchedBy;

  /// A topic whose subscribe or unsubscribe throws, to test a failure.
  String? failing;

  /// The topics currently subscribed.
  final Set<String> topics = {};

  final StreamController<RemoteMessage> _foreground =
      StreamController.broadcast();
  final StreamController<RemoteMessage> _opened = StreamController.broadcast();

  /// Hands [message] to [foreground] listeners.
  void deliver(RemoteMessage message) => _foreground.add(message);

  /// Hands [message] to [opened] listeners.
  void open(RemoteMessage message) => _opened.add(message);

  @override
  Future<bool> requestPermission() async => granted;

  @override
  Future<void> presentInForeground() async {}

  @override
  Future<void> subscribe(String topic) async {
    if (topic == failing) throw StateError('subscribe $topic failed');
    topics.add(topic);
  }

  @override
  Future<void> unsubscribe(String topic) async {
    if (topic == failing) throw StateError('unsubscribe $topic failed');
    topics.remove(topic);
  }

  @override
  Stream<RemoteMessage> get foreground => _foreground.stream;

  @override
  Stream<RemoteMessage> get opened => _opened.stream;

  @override
  Future<RemoteMessage?> initialMessage() async => launchedBy;

  @override
  void onBackground(BackgroundMessageHandler handler) {}
}
