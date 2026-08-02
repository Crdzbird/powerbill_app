part of 'onesignal_cubit.dart';

/// Which push topics this device is subscribed to, plus OS permission.
///
/// Replaces the previous `Cubit<bool>`: a single boolean cannot express two
/// independent topics, nor tell "not subscribed" apart from "the subscription
/// call failed".
final class OnesignalState extends Equatable {
  const OnesignalState({
    this.hasPermission = false,
    this.topics = const {},
    this.isBusy = false,
    this.error,
  });

  /// Whether the OS has granted notification permission.
  ///
  /// Tracked separately from [topics]: a device can still be subscribed
  /// server-side after the user revokes permission in system settings, and the
  /// UI should not pretend otherwise.
  final bool hasPermission;

  /// The subscribed topics — the authoritative desired state.
  final Set<SubscriptionTopic> topics;

  /// Whether a subscription call is in flight.
  final bool isBusy;

  /// The last failure, or null.
  ///
  /// Branch on `error.code`, never on `error.message`.
  final ApiError? error;

  /// Whether the cheapest-hour notification is on.
  bool get lowestFare => topics.contains(SubscriptionTopic.lowestFare);

  /// Whether the above-average-price notification is on.
  bool get aboveAvg => topics.contains(SubscriptionTopic.aboveAvg);

  /// Whether any topic is on.
  bool get isSubscribed => topics.isNotEmpty;

  OnesignalState copyWith({
    bool? hasPermission,
    Set<SubscriptionTopic>? topics,
    bool? isBusy,
    ApiError? error,
    bool clearError = false,
  }) {
    return OnesignalState(
      hasPermission: hasPermission ?? this.hasPermission,
      topics: topics ?? this.topics,
      isBusy: isBusy ?? this.isBusy,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [hasPermission, topics, isBusy, error];
}
