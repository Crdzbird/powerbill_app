import 'package:app/presentation/best_hours/models/appliance.dart';
import 'package:app/presentation/best_hours/models/appliance_store.dart';
import 'package:bloc/bloc.dart';
import 'package:local_preferences/local_preferences.dart';

/// The appliances somebody added, and nothing else.
///
/// Separate from the Best hours cubit because the two answer different
/// questions and change at different times: this list survives a failed fetch,
/// an empty day and a change of tariff day, none of which have anything to do
/// with what somebody owns.
final class AppliancesCubit extends Cubit<List<Appliance>> {
  AppliancesCubit(this._preferences) : super(_preferences.customAppliances);

  final PreferencesDataSource _preferences;

  /// Whether the list is at the limit the selector can show.
  bool get isFull => state.length >= ApplianceStore.maximum;

  /// Adds one, unless the list is full or already holds that name.
  ///
  /// The store decides, and what it returns is what was kept, so a rejected
  /// addition emits the unchanged list rather than one the preferences do not
  /// agree with.
  Future<void> add(Appliance appliance) async =>
      emit(await _preferences.addAppliance(appliance));

  /// Removes one.
  Future<void> remove(Appliance appliance) async =>
      emit(await _preferences.removeAppliance(appliance));
}
