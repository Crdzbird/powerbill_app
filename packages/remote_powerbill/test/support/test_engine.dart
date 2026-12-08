import 'dart:convert';
import 'dart:io';

import 'package:cipherbird/cipherbird.dart';

/// The CipherBird engine for host tests, or null where there is none.
///
/// On a device the engine is linked into the process. A `flutter test` run on
/// the host has no such process image, so this opens the macOS framework the
/// package ships beside its iOS one, or the library `CIPHERBIRD_LIBRARY`
/// names. Elsewhere the tests that need it skip rather than fail.
CipherBird? testEngine() {
  final path =
      Platform.environment['CIPHERBIRD_LIBRARY'] ?? _bundledMacosEngine();
  if (path == null || !File(path).existsSync()) return null;
  return CipherBird.load(path)..init();
}

String? _bundledMacosEngine() {
  if (!Platform.isMacOS) return null;
  final root = _packageRoot('cipherbird');
  if (root == null) return null;
  return root
      .resolve(
        'ios/cipherbird/CipherBird.xcframework/macos-arm64/'
        'CipherBird.framework/CipherBird',
      )
      .toFilePath();
}

/// Where [name] lives, from the nearest `.dart_tool/package_config.json`.
///
/// `Isolate.resolvePackageUriSync` would say the same, but `flutter test`
/// does not support it.
Uri? _packageRoot(String name) {
  for (var dir = Directory.current; ; dir = dir.parent) {
    final config = File('${dir.path}/.dart_tool/package_config.json');
    if (config.existsSync()) {
      final json =
          jsonDecode(config.readAsStringSync()) as Map<String, Object?>;
      final packages = (json['packages']! as List).cast<Map<String, Object?>>();
      final entry = packages.where((p) => p['name'] == name).firstOrNull;
      if (entry == null) return null;
      final rootUri = '${entry['rootUri']}'.replaceFirst(RegExp(r'/?$'), '/');
      return config.parent.uri.resolve(rootUri);
    }
    if (dir.parent.path == dir.path) return null;
  }
}
