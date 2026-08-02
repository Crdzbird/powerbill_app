import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';

/// Whether the user turned on translucent chrome.
///
/// Off unless the stored value says otherwise, so an absent preference and a
/// fresh install both land on the solid surfaces rather than on the effect.
///
/// The platform check is deliberately not here. `GlassScope` decides where
/// glass may render; this only carries what the user asked for, so the
/// preference survives moving between an iPhone and an Android phone signed
/// into the same account.
final class GlassCubit extends Cubit<bool> {
  GlassCubit(PreferencesDataSource preferences)
    : _preferences = preferences,
      super(_read(preferences));

  final PreferencesDataSource _preferences;

  static bool _read(PreferencesDataSource preferences) =>
      preferences.read<bool>(PreferencesEnum.liquidGlass.cachedName) ?? false;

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
