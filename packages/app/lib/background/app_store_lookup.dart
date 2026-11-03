import 'dart:convert';

import 'package:app/background/release_lookup.dart';
import 'package:app/background/uri_text.dart';
import 'package:app/models/app_release.dart';
import 'package:app/models/extensions/version_order.dart';
import 'package:url_launcher/url_launcher.dart';

/// Asks the App Store what it is serving and compares it with this build.
///
/// Apple publishes no update API, so this is the lookup endpoint the store's
/// own web pages use: public, unauthenticated, and the same answer the store
/// would give. It returns the version name, which is why the sheet can say
/// which release it is offering on iOS and cannot on Android.
///
/// Queried by numeric id rather than bundle id. A build whose id is missing
/// from the environment has nowhere to look and nowhere to send anyone, so it
/// offers nothing instead of opening a store page for an app that is not this
/// one.
final class AppStoreLookup implements ReleaseLookup {
  /// Creates the lookup for a build calling itself [installed].
  const AppStoreLookup({
    required this.appStoreId,
    required this.installed,
    this.read = readUriText,
  });

  /// The App Store's numeric id for this app.
  final String appStoreId;

  /// The version name of the running build.
  final String installed;

  /// How the lookup is fetched. Injectable so a test needs no socket.
  final UriReader read;

  Uri get _lookup => Uri.https('itunes.apple.com', '/lookup', {
    'id': appStoreId,
  });

  Uri get _listing =>
      Uri.https('apps.apple.com', '/app/id$appStoreId', {'mt': '8'});

  @override
  Future<AppRelease?> newerRelease() async {
    if (appStoreId.isEmpty) return null;
    final body = await read(_lookup);
    if (body == null) return null;
    final version = _versionIn(body);
    if (!version.isNewerThan(installed)) return null;
    return AppRelease(id: version, name: version);
  }

  /// The one field this needs, read defensively.
  ///
  /// The endpoint answers `resultCount: 0` with an empty list for an id it
  /// does not know, which is an ordinary answer rather than an error, and a
  /// malformed body is a reason to stay quiet rather than to throw on a launch.
  String _versionIn(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is! Map<String, dynamic>) return '';
      final results = decoded['results'];
      if (results is! List || results.isEmpty) return '';
      final first = results.first;
      if (first is! Map<String, dynamic>) return '';
      return first['version'] as String? ?? '';
    } on Object {
      return '';
    }
  }

  @override
  Future<void> openUpdate() async {
    if (appStoreId.isEmpty) return;
    await launchUrl(_listing, mode: LaunchMode.externalApplication);
  }
}
