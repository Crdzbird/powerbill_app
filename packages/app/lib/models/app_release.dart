import 'package:equatable/equatable.dart';

/// A release the store is offering that this build is not.
final class AppRelease extends Equatable {
  /// Creates a release identified by [id] and shown as [name].
  const AppRelease({required this.id, this.name = ''});

  /// What this release is, for remembering that it has been offered already.
  ///
  /// Opaque, and never shown. The App Store gives a version name and Play a
  /// version code, so the two platforms disagree about what a release is
  /// called while agreeing that this one is not the one running. Keyed on it
  /// rather than on a flag, a declined offer stays declined for that release
  /// and the next release asks again.
  final String id;

  /// What the store calls it, when the store says.
  ///
  /// Empty on Android. Play reports an available update as a version code, an
  /// integer that has nothing to do with the name a user would recognise, and
  /// inventing a name from it would be a lie on the one sheet where being
  /// wrong is worst. The sheet leaves the line out rather than guessing.
  final String name;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [id, name];
}
