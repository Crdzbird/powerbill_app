import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:local_gdpr/local_gdpr.dart';
import 'package:local_preferences/local_preferences.dart';

/// Whether the user agreed to analytics.
///
/// ## The stored answer is the truth, not Firebase
///
/// This used to take its state from Firebase, by reading back the flag it had
/// set. That looked reasonable and was the source of a consent bug: Firebase
/// keeps two collection switches, the app-wide one defaults to *on*, and
/// reading it therefore reported "agreed" on an install that had never been
/// asked. Nothing was wrong with the write; the mistake was treating an SDK's
/// default as a record of what a person said.
///
/// So the answer is kept here, in preferences, and Firebase is only ever
/// written to. Absent means no, which is the only safe reading of "we have no
/// record of asking" — and it is what makes an install from before any of this
/// end up switched off without needing a migration to go and find it.
///
/// [applyStored] pushes that answer into Firebase on every launch, so the two
/// cannot drift apart again whatever the SDK defaults to next.
final class GdprCubit extends Cubit<bool> {
  GdprCubit(
    GdprLocalDatasource gdprLocalDatasource,
    PreferencesDataSource preferences,
  ) : _gdprLocalDatasource = gdprLocalDatasource,
      _preferences = preferences,
      super(_stored(preferences));

  final GdprLocalDatasource _gdprLocalDatasource;
  final PreferencesDataSource _preferences;

  static bool _stored(PreferencesDataSource preferences) =>
      preferences.read<bool>(PreferencesEnum.analyticsAllowed.cachedName) ??
      false;

  /// Applies the stored answer to Firebase. Call once, at startup.
  ///
  /// Does not emit: the state already is the stored answer. This exists to
  /// make the SDK agree with it, including on the launch after an upgrade,
  /// where Firebase may be carrying a default nobody chose.
  Future<void> applyStored() => _push(state);

  /// Records agreement and turns collection on.
  Future<void> enableGdpr() => _change(allowed: true);

  /// Records refusal and turns collection off.
  Future<void> disableGdpr() => _change(allowed: false);

  Future<void> _change({required bool allowed}) async {
    // Stored before the SDK call: if that throws, the record still matches
    // what the user asked for and the next launch will apply it again.
    await _preferences.write<bool>(
      PreferencesEnum.analyticsAllowed.cachedName,
      value: allowed,
    );
    await _push(allowed);
    emit(allowed);
  }

  Future<void> _push(bool allowed) => allowed
      ? _gdprLocalDatasource.enableAutomaticDataCollectionEnabled()
      : _gdprLocalDatasource.disableAutomaticDataCollectionEnabled();
}
