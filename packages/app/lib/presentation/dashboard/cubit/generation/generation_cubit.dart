import 'package:app/presentation/app/closed_guard.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

/// What today's electricity was made from.
///
/// Its own cubit because it is a different question from the price, answered
/// by a different endpoint, and a failure to answer it must not disturb the
/// screen that shows the price.
final class GenerationCubit extends Cubit<GenerationMix?>
    with ClosedGuard<GenerationMix?> {
  GenerationCubit(this._repository) : super(null);

  final PowerbillRepository _repository;

  /// Loads the mix for the current tariff day.
  ///
  /// Null on any failure, and null is how the card knows to stay away. There
  /// is nothing a reader could do about REData being down, and a red box where
  /// a nice-to-know used to be would be worse than the space it saves.
  @awaitNotRequired
  Future<void> load({DateTime? now}) async {
    final day = await _repository.currentTariffDay(now: now);
    final result = await _repository.generationMix(day);
    final mix = result.$2;
    emit(mix == null || mix.isEmpty ? null : mix);
  }
}
