import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_preferences/local_preferences.dart';

/// Whether the price band is also tapped out on the motor.
///
/// Off unless the stored value says otherwise, so an install that has never
/// been asked stays silent. A phone that buzzes at a touch nobody expected is
/// worse than a feature nobody found.
///
/// The device check is deliberately not here — `BandHaptics` asks the motor
/// what it can do at the moment of use. This only carries what the user asked
/// for, so the answer survives moving to a phone with a different motor.
final class HapticCuesCubit extends Cubit<bool> {
  HapticCuesCubit(PreferencesDataSource preferences)
    : _preferences = preferences,
      super(_read(preferences));

  final PreferencesDataSource _preferences;

  static bool _read(PreferencesDataSource preferences) =>
      preferences.read<bool>(PreferencesEnum.hapticCues.cachedName) ?? false;

  /// Turns the cue on or off, and persists the choice.
  Future<void> change({required bool enabled}) async {
    if (enabled == state) return;
    await _preferences.write<bool>(
      PreferencesEnum.hapticCues.cachedName,
      value: enabled,
    );
    emit(enabled);
  }
}
