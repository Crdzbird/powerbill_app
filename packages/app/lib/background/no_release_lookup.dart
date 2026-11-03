import 'package:app/background/release_lookup.dart';
import 'package:app/models/app_release.dart';

/// The lookup for platforms with no store to ask.
///
/// Desktop and web builds of this app are not distributed, and a test running
/// on the VM has no store either. Both are better served by an answer than by
/// a platform check at the one call site, which is how the prompt stays the
/// same code everywhere.
final class NoReleaseLookup implements ReleaseLookup {
  /// Creates the lookup.
  const NoReleaseLookup();

  @override
  Future<AppRelease?> newerRelease() async => null;

  @override
  Future<void> openUpdate() async {}
}
