/// Comparing two version names without trusting either of them.
extension VersionOrder on String {
  /// Whether this version name sorts after [other].
  ///
  /// Dotted numbers, compared segment by segment, with a missing segment read
  /// as zero so 1.2 and 1.2.0 are the same release. Anything that is not a
  /// number counts as zero: build metadata like `1.2.3+45` or `1.2.3-rc1`
  /// should not make a release look newer than it is, and a store that one day
  /// answers with something unparseable should produce no prompt rather than a
  /// permanent one.
  ///
  /// False when either side is empty. No version to compare is not a newer
  /// version, and the caller has nothing to offer.
  bool isNewerThan(String other) {
    if (isEmpty || other.isEmpty) return false;
    final mine = _segments(this);
    final theirs = _segments(other);
    final length = mine.length > theirs.length ? mine.length : theirs.length;
    for (var i = 0; i < length; i++) {
      final a = i < mine.length ? mine[i] : 0;
      final b = i < theirs.length ? theirs[i] : 0;
      if (a != b) return a > b;
    }
    return false;
  }

  static List<int> _segments(String version) => version
      .split('+')
      .first
      .split('-')
      .first
      .split('.')
      .map((part) => int.tryParse(part.trim()) ?? 0)
      .toList();
}
