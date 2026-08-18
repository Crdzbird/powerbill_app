import 'package:app/presentation/compare/models/energy_contract.dart';
import 'package:local_preferences/local_preferences.dart';

/// Where somebody's own contract is kept.
extension ContractStore on PreferencesDataSource {
  /// What they said they pay, or null when they never said.
  EnergyContract? get energyContract =>
      EnergyContract.parse(read<String>(_key));

  /// Records a contract, or forgets it when handed null.
  ///
  /// Forgetting is a real operation rather than storing zeroes: a contract at
  /// zero would compare as free power and report an enormous saving.
  Future<void> setEnergyContract(EnergyContract? contract) => contract == null
      ? clear(_key)
      : write<String>(_key, value: contract.toJson());

  static String get _key => PreferencesEnum.energyContract.cachedName;
}
