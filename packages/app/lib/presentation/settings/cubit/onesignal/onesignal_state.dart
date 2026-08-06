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
    this.catalogue = const [],
    this.isBusy = false,
    this.error,
  });

  /// Whether the OS has granted notification permission.
  ///
  /// Tracked separately from [topics]: a device can still be subscribed
  /// server-side after the user revokes permission in system settings, and the
  /// UI should not pretend otherwise.
  final bool hasPermission;

  /// The subscribed topics, by wire name — the authoritative desired state.
  final Set<String> topics;

  /// The catalogue the backend offers, described in the app's language.
  ///
  /// Empty until it loads. The switches are built from this, not from a local
  /// list, so a topic the backend adds appears without an app release and one
  /// it does not accept cannot be offered.
  final List<NotificationTopic> catalogue;

  /// Whether a subscription call is in flight.
  final bool isBusy;

  /// The last failure, or null.
  ///
  /// Branch on `error.code`, never on `error.message`.
  final ApiError? error;

  /// Whether [topic] is on.
  bool isOn(String topic) => topics.contains(topic);

  /// Whether any topic is on.
  bool get isSubscribed => topics.isNotEmpty;

  OnesignalState copyWith({
    bool? hasPermission,
    Set<String>? topics,
    List<NotificationTopic>? catalogue,
    bool? isBusy,
    ApiError? error,
    bool clearError = false,
  }) {
    return OnesignalState(
      hasPermission: hasPermission ?? this.hasPermission,
      topics: topics ?? this.topics,
      catalogue: catalogue ?? this.catalogue,
      isBusy: isBusy ?? this.isBusy,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [
    hasPermission,
    topics,
    catalogue,
    isBusy,
    error,
  ];
}
