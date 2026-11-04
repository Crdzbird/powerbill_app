import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';

/// Whether the user wants translucent chrome.
///
/// A fresh install starts with the effect on where it can render, which is
/// iOS, and off everywhere else. Once the switch in Settings is touched the
/// stored answer wins on every platform, so turning it off sticks.
///
/// Where glass may actually render is still `GlassScope`'s call. The platform
/// is only read here to choose the starting value, and it defaults to the
/// device's own so tests can pin it without a debug global.
final class GlassCubit extends Cubit<bool> {
  GlassCubit(PreferencesDataSource preferences, {TargetPlatform? platform})
    : _preferences = preferences,
      super(_read(preferences, platform ?? defaultTargetPlatform));

  final PreferencesDataSource _preferences;

  static bool _read(PreferencesDataSource preferences, TargetPlatform os) =>
      preferences.read<bool>(PreferencesEnum.liquidGlass.cachedName) ??
      os == TargetPlatform.iOS;

  /// Turns the effect on or off, and persists the choice.
  Future<void> change({required bool enabled}) async {
    if (enabled == state) return;
    await _preferences.write<bool>(
      PreferencesEnum.liquidGlass.cachedName,
      value: enabled,
    );
    emit(enabled);
  }
}
