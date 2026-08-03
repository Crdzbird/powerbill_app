import 'package:equatable/equatable.dart';

/// The push notification topics a device can subscribe to.
///
/// Stored server-side as OneSignal tags and managed through
/// `/api/subscriptions`.
enum SubscriptionTopic {
  /// The cheapest hour of the day.
  lowestFare('lowest_fare'),

  /// The price rising above today's average.
  aboveAvg('above_avg'),

  /// The cheapest three-hour block still ahead, for planning a long load.
  window('window'),

  /// Power at or near nothing — a price at or below one cent.
  free('free'),

  /// A day well off its own thirty-day baseline, cheap or dear.
  unusual('unusual'),

  /// The next interval costing at least twice the current one.
  spike('spike');

  const SubscriptionTopic(this.wire);

  /// The literal string the API expects in the `topics` array.
  final String wire;

  /// Maps a wire string onto a topic, or null when the API adds one this
  /// build does not know about.
  static SubscriptionTopic? fromWire(String? wire) {
    for (final topic in values) {
      if (topic.wire == wire) return topic;
    }
    return null;
  }
}

/// A device's push subscription, as returned by `GET /api/subscriptions/{token}`.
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
  factory Subscription.fromMap(Map<String, dynamic>? json) {
    if (json == null) return const Subscription();
    final raw = json['topics'];
    return Subscription(
      deviceToken: json['device_token'] as String? ?? '',
      topics: raw is List
          ? raw
                .map((topic) => SubscriptionTopic.fromWire(topic as String?))
                .nonNulls
                .toSet()
          : const {},
    );
  }

  /// The OneSignal id identifying this device.
  final String deviceToken;

  /// The topics this device is currently subscribed to.
  final Set<SubscriptionTopic> topics;

  /// Whether [topic] is currently active.
  bool has(SubscriptionTopic topic) => topics.contains(topic);

  /// The request body for `POST /api/subscriptions`.
  Map<String, dynamic> get toMap => {
    'device_token': deviceToken,
    'topics': topics.map((topic) => topic.wire).toList(),
  };

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [deviceToken, topics];
}
