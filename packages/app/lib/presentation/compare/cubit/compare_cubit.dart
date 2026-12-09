import 'dart:async';

import 'package:app/presentation/app/closed_guard.dart';
import 'package:bloc/bloc.dart';
import 'package:decimal/decimal.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

part 'compare_state.dart';
part 'source_comparison.dart';

/// Puts every price series side by side for one day.
final class CompareCubit extends Cubit<CompareState>
    with ClosedGuard<CompareState> {
  CompareCubit(PowerbillRepository powerbillRepository)
    : _powerbillRepository = powerbillRepository,
      super(const CompareLoading());

  final PowerbillRepository _powerbillRepository;

  /// Loads the catalogue and each series' aggregates for [localDate].
  ///
  /// Defaults to the publication zone's current tariff day, not the device's.
  /// The catalogue and the comparison are asked for together, not in turn.
  ///
  /// The comparison is the point of the screen, so a failure there is fatal
  /// to it. A missing catalogue is not: the stats rows still name their
  /// source, so the screen degrades to codes rather than pretty names.
  @awaitNotRequired
  Future<void> load({String? localDate}) async {
    emit(const CompareLoading());
    final day = localDate ?? await _powerbillRepository.currentTariffDay();

    final (sources, stats) = await (
      _powerbillRepository.sources(),
      _powerbillRepository.compareSources(day),
    ).wait;

    final error = stats.$1;
    if (error != null) {
      emit(CompareError(error));
      return;
    }

    emit(
      CompareLoaded(
        localDate: day,
        sources: sources.$2 ?? const [],
        stats: stats.$2 ?? const [],
      ),
    );
  }
}
