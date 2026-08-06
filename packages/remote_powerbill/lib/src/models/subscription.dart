import 'package:equatable/equatable.dart';
import 'package:remote_powerbill/src/models/notification_topic.dart';

/// A device's push subscription, as returned by `GET /api/subscriptions`.
///
/// ## `topics` is the complete desired state, not a delta
///
/// Anything omitted from a `POST` is unsubscribed. Always send the full list —
/// that is what makes the call idempotent, so a retry is safe and never acts
/// as a toggle. Two settings switches map to one `POST` carrying both current
/// values.
final class Subscription extends Equatable {
  const Subscription({this.deviceToken = '', this.topics = const {}});

  /// Builds a [Subscription] from the envelope's `data` object.
  ///
  /// `topics` arrives in two shapes and both are read here, because this one
  /// model is used for the request and the response. The request sends an
  /// array of names; the response sends an object keyed by name whose values
  /// say whether each is on — and reading only the array, as this did, meant
  /// a subscribed device always loaded as subscribed to nothing.
  factory Subscription.fromMap(Map<String, dynamic>? json) {
    if (json == null) return const Subscription();
    final raw = json['topics'];
    return Subscription(
      deviceToken: json['device_token'] as String? ?? '',
      topics: switch (raw) {
        final Map<String, dynamic> map => {
          for (final entry in map.entries)
            if (entry.value == true) entry.key,
        },
        final List<dynamic> list => list.whereType<String>().toSet(),
        _ => const {},
      },
    );
  }

  /// The OneSignal id identifying this device.
  final String deviceToken;

  /// The topics this device is currently subscribed to, by wire name.
  ///
  /// Plain strings, not an enum: the catalogue is server-owned and a build
  /// that turns an unknown name into `null` drops a topic the user is
  /// actually subscribed to. See [NotificationTopic].
  final Set<String> topics;

  /// Whether [topic] is currently active.
  bool has(String topic) => topics.contains(topic);

  /// The request body for `POST /api/subscriptions`.
  Map<String, dynamic> get toMap => {
    'device_token': deviceToken,
    'topics': topics.toList(),
  };

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [deviceToken, topics];
}
