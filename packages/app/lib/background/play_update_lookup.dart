import 'package:app/background/release_lookup.dart';
import 'package:app/models/app_release.dart';
import 'package:flutter/services.dart';

/// Play's own update check, over the channel the Android half answers on.
///
/// A bridge rather than a plugin, which is how this app already reaches Play
/// Integrity: the library is one line of Gradle and the Kotlin is twenty
/// lines, against a dependency that would own the version of Play Core the
/// whole app builds against.
///
/// Play reports an available update as a version code, which identifies the
/// release without naming it, so it travels as [AppRelease.id] and
/// [AppRelease.name] stays empty. In exchange Play installs in place:
/// [openUpdate] hands over to its own full-screen flow and the app comes back
/// already updated, a shorter path than any store listing.
final class PlayUpdateLookup implements ReleaseLookup {
  /// Creates the client, optionally over a different channel for tests.
  const PlayUpdateLookup({this._channel = _defaultChannel});

  static const MethodChannel _defaultChannel = MethodChannel(
    'ni.devotion.powerbill/app_update',
  );

  final MethodChannel _channel;

  @override
  Future<AppRelease?> newerRelease() async {
    final code = await _ask<int>('availableVersionCode');
    if (code == null) return null;
    return AppRelease(id: '$code');
  }

  @override
  Future<void> openUpdate() => _ask<void>('start');

  /// One call, with every ordinary failure read as "no".
  ///
  /// An emulator, a sideloaded build, a device with no Play Services, a debug
  /// build Play has never heard of: all of them answer with an error, and all
  /// of them mean there is no update to offer rather than something to report.
  Future<T?> _ask<T>(String method) async {
    try {
      return await _channel.invokeMethod<T>(method);
    } on Object {
      return null;
    }
  }
}
