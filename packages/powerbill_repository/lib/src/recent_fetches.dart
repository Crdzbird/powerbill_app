import 'package:clock/clock.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// When each series was last fetched whole, so it is not fetched again for a
/// while.
///
/// The request without dates is unbounded on purpose: it returns everything
/// the server holds, and that answer is the truth for any span inside it. A
/// span holding today can never be settled from dates alone, so before this
/// every History open on the current month, and every Compare open, asked
/// for all of it again. Within [freshFor] of a successful fetch the cache
/// already holds that answer.
///
/// In memory only. A relaunch asks once, which is what a relaunch is for.
final class RecentFetches {
  /// Creates a record with nothing fetched.
  factory RecentFetches() = RecentFetches._;

  RecentFetches._();

  /// How long a whole fetch stands in for the next one.
  static const Duration freshFor = Duration(minutes: 15);

  final Map<(String?, String?), DateTime> _fetchedAt = {};

  /// Whether [source] was fetched whole, in the current language, recently.
  bool isFresh(String? source) {
    final at = _fetchedAt[_key(source)];
    if (at == null) return false;
    final age = clock.now().difference(at);
    return !age.isNegative && age < freshFor;
  }

  /// Records that [source] was just fetched whole.
  void markFetched(String? source) => _fetchedAt[_key(source)] = clock.now();

  (String?, String?) _key(String? source) => (source, ApiLanguage.tag);
}
