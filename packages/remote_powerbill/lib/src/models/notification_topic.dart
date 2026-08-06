import 'package:equatable/equatable.dart';

/// One subscribable push topic, from `GET /api/subscriptions/topics`.
///
/// ```json
/// {"name": "lowest_fare",
///  "description": "The cheapest hour of the day has started"}
/// ```
///
/// ## Enumerate these; do not hard-code them
///
/// The endpoint's own documentation says so, and the app had already proved
/// why: it shipped an enum of six topic names, of which the live service
/// accepts three — two of the others were near-misses (`window` for
/// `cheapest_window`, `spike` for `price_spike`) that a compiler cannot catch,
/// because they are strings the server matches, not symbols it shares.
///
/// So there is deliberately no enum here. [name] is whatever the server said,
/// and it travels back out in the `topics` array untouched.
///
/// ## There is no title, and that is the whole model
///
/// The API sends a name and a sentence. The name is an identifier and is not
/// translated; the sentence is, and is the only user-facing text there is — so
/// it is what a switch is labelled with. Inventing a short title client-side
/// would put the app back in the business of holding a parallel copy of a
/// list the server owns.
final class NotificationTopic extends Equatable {
  const NotificationTopic({this.name = '', this.description = ''});

  /// Reads one entry, tolerating a missing field rather than dropping the row:
  /// a topic with no description is still a topic the server accepts.
  factory NotificationTopic.fromMap(Map<String, dynamic>? json) {
    if (json == null) return const NotificationTopic();
    return NotificationTopic(
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }

  /// The wire identifier, e.g. `lowest_fare`. Never shown, never translated.
  final String name;

  /// What subscribing gets you, in the language `X-Language` asked for.
  final String description;

  /// Whether this entry is usable — a row with no name cannot be subscribed
  /// to, whatever else it carries.
  bool get isValid => name.isNotEmpty;

  @override
  List<Object?> get props => [name, description];
}
