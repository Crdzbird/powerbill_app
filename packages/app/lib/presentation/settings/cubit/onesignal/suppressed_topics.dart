import 'package:remote_powerbill/remote_powerbill.dart';

/// Topics the backend advertises but does not actually deliver.
///
/// ## Why this exists at all, one commit after the opposite
///
/// The switches were just moved off a hard-coded enum and onto
/// `GET /api/subscriptions/topics`, precisely so the app stops holding its own
/// copy of a server-owned list. This is a small, deliberate exception to that,
/// not a retreat from it.
///
/// A **denylist**, not an allowlist, and the distinction is the whole point: a
/// topic the backend adds tomorrow still appears on its own, and only these
/// two named ones are held back. An allowlist would freeze the list again and
/// undo the change that made it server-owned.
///
/// ## The real fix is server-side
///
/// A switch that promises a notification which never arrives is worse than no
/// switch — the user turns it on, waits, and concludes the app is broken. So
/// they are hidden here in the meantime. But the endpoint should stop
/// advertising a topic it cannot deliver, and when it does, deleting the name
/// from this set is the entire change.
///
/// Suppression also *unsubscribes*: a device already subscribed to one of
/// these from an earlier build would otherwise keep a subscription it can
/// neither see nor switch off.
const suppressedTopics = <String>{
  // Never fires.
  'cheapest_window',
  // Never fires.
  'price_spike',
};

/// The catalogue without the topics that never fire.
List<NotificationTopic> withoutSuppressed(List<NotificationTopic>? topics) => [
  for (final topic in topics ?? const <NotificationTopic>[])
    if (!suppressedTopics.contains(topic.name)) topic,
];

/// A subscription without them, so the next write unsubscribes a device that
/// still carries one from an earlier build rather than re-asserting it.
Set<String> withoutSuppressedNames(Set<String>? names) =>
    {...?names}..removeAll(suppressedTopics);
