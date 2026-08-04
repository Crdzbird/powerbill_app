/// Tolerant readers for legal content that arrives over the network.
///
/// Kept apart from the model because they are the whole reason a malformed
/// payload renders a partial policy instead of throwing.
library;

String? legalString(Object? value) =>
    value is String && value.isNotEmpty ? value : null;

List<String> legalStringList(Object? value) => [
  if (value is List)
    for (final entry in value)
      if (entry is String && entry.isNotEmpty) entry,
];
