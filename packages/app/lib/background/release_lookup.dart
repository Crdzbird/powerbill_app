import 'package:app/models/app_release.dart';

/// Reads a text resource, so a test can answer without a socket.
typedef UriReader = Future<String?> Function(Uri uri);

/// Whether the store has a newer build than this one, and how to go and get it.
///
/// Detection and the update itself sit behind one interface because the two
/// are the same decision on both platforms and a different one on each: the
/// App Store can be asked what it is serving but not told to install it, while
/// Play will install in place and declines to say what the release is called.
/// Splitting them would mean pairing a detector with the one updater that
/// matches it at every call site.
///
/// It is an interface rather than a platform check at the point of use so that
/// the launch prompt can be tested, and so that moving the question to the
/// backend later, which is the one place that could answer it the same way
/// everywhere, is a change to one implementation.
abstract interface class ReleaseLookup {
  /// The store's release when it is newer than the running build, else null.
  ///
  /// Never throws. No network, no store, a sideloaded build, a device without
  /// Play, an answer in a shape this does not recognise: all of them mean the
  /// same thing to a caller, which is that there is nothing to offer.
  Future<AppRelease?> newerRelease();

  /// Takes the user to the update, however this platform does that.
  Future<void> openUpdate();
}
