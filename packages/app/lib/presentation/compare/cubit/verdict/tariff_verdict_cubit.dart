import 'package:app/presentation/app/closed_guard.dart';
import 'package:app/presentation/compare/models/contract_store.dart';
import 'package:app/presentation/compare/models/energy_contract.dart';
import 'package:app/presentation/compare/models/tariff_verdict.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:local_preferences/local_preferences.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// The contract somebody entered, and how it did.
final class TariffVerdictState extends Equatable {
  const TariffVerdictState({this.contract, this.verdict});

  /// What they told the app they pay, or null if they never did.
  final EnergyContract? contract;

  /// How that compares, or null when there is not enough cached to say.
  final TariffVerdict? verdict;

  @override
  List<Object?> get props => [contract, verdict];
}

/// Whether somebody is on the right tariff, worked out from days already here.
final class TariffVerdictCubit extends Cubit<TariffVerdictState>
    with ClosedGuard<TariffVerdictState> {
  TariffVerdictCubit(this._repository, this._preferences)
    : super(TariffVerdictState(contract: _preferences.energyContract));

  /// How far back to compare over.
  ///
  /// A month, because the answer is meant to survive a windy week. The server
  /// keeps a rolling window shorter than this, so in practice the comparison
  /// runs over whatever it holds, and the verdict says how many days that was.
  static const int window = 30;

  final PowerbillRepository _repository;
  final PreferencesDataSource _preferences;

  /// Compares over the days the cache and the server can supply between them.
  @awaitNotRequired
  Future<void> load() async {
    final contract = state.contract;
    if (contract == null) return;

    final today = await _repository.currentTariffDay();
    final result = await _repository.fetchRange(
      fromLocalDate: today.plusDays(-window),
      toLocalDate: today,
    );

    emit(
      TariffVerdictState(
        contract: contract,
        // A failed fetch leaves the contract on screen with no verdict, which
        // is the truthful state: nothing is known yet, and nothing is claimed.
        verdict: TariffVerdict.of(
          intervals: result.$2 ?? const [],
          contract: contract,
        ),
      ),
    );
  }

  /// Records a contract, or forgets the one that was there, then recompares.
  Future<void> save(EnergyContract? contract) async {
    await _preferences.setEnergyContract(contract);
    emit(TariffVerdictState(contract: contract));
    await load();
  }
}
