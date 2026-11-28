/// What has to change to go from the topics last synced to the ones wanted.
final class TopicDiff {
  /// Compares [synced], what the device is on, with [desired].
  const factory TopicDiff({
    required Set<String> synced,
    required Set<String> desired,
  }) = TopicDiff._;

  const TopicDiff._({required this.synced, required this.desired});

  /// The topics the device was last subscribed to.
  final Set<String> synced;

  /// The topics it should be subscribed to.
  final Set<String> desired;

  /// Wanted and not yet subscribed.
  Set<String> get subscribe => desired.difference(synced);

  /// Subscribed and no longer wanted.
  Set<String> get unsubscribe => synced.difference(desired);

  /// Whether there is nothing to do.
  bool get isEmpty => subscribe.isEmpty && unsubscribe.isEmpty;
}
