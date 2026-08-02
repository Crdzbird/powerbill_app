import 'dart:async';

import 'package:daltonism/src/daltonism/daltonism_datasource.dart';

/// A simple in-memory implementation of [DaltonismStorage] for testing,
/// prototyping, or use cases that don't need persistence.
///
/// Values are lost when the app restarts.
///
/// ```dart
/// final storage = InMemoryDaltonismStorage();
/// final daltonism = Daltonism(storage);
/// ```
final class InMemoryDaltonismStorage implements DaltonismStorage {
  final _data = <String, String>{};
  final _controllers = <String, StreamController<String?>>{};

  @override
  Future<void> write(String key, String value) async {
    _data[key] = value;
    _controllerFor(key).add(value);
  }

  @override
  String? read(String key) => _data[key];

  @override
  Stream<String?> listen(String key) => _controllerFor(key).stream;

  /// Removes a single key.
  Future<void> remove(String key) async {
    _data.remove(key);
    _controllerFor(key).add(null);
  }

  /// Removes all stored values.
  Future<void> clear() async {
    _data.clear();
    for (final controller in _controllers.values) {
      controller.add(null);
    }
  }

  /// Disposes all stream controllers. Call when done with the storage.
  void dispose() {
    for (final controller in _controllers.values) {
      // dispose() is synchronous; closing is fire-and-forget by necessity.
      unawaited(controller.close());
    }
    _controllers.clear();
  }

  StreamController<String?> _controllerFor(String key) =>
      _controllers.putIfAbsent(
        key,
        StreamController<String?>.broadcast,
      );
}
