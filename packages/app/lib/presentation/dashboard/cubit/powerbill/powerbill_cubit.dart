import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

part 'powerbill_state.dart';

/// Owns the day's intervals and which one is current.
final class PowerbillCubit extends Cubit<PowerbillState> {
  PowerbillCubit(PowerbillRepository powerbillRepository)
    : _powerbillRepository = powerbillRepository,
      super(PowerbillLoading());

  final PowerbillRepository _powerbillRepository;

  List<PowerbillEntity> get _powerbills => switch (state) {
    final PowerbillLoaded loaded => loaded.powerbills,
    _ => const [],
  };

  /// Re-resolves which interval is playing at [current].
  ///
  /// Matches on absolute instants (`startsAt <= now < endsAt`) rather than by
  /// comparing `.hour`. The old hour-index match broke three ways: it could
  /// not represent the 15-minute wholesale series, it misfired on Spain's
  /// 23- and 25-hour DST days, and it compared device-local hours against
  /// timestamps that were not in the device's zone.
  Future<void> checkCurrentTariff(DateTime current) async {
    final loaded = state;
    if (loaded is! PowerbillLoaded) return;

    final match = _powerbills.currentAt(current);
    // Nothing to do if the same interval is still current — emitting here
    // would rebuild the dashboard on every timer tick.
    if (match == loaded.currentPowerbill) return;

    emit(
      PowerbillLoaded(
        powerbills: _powerbills,
        currentPowerbill: match,
        cheapestPowerbill: loaded.cheapestPowerbill,
      ),
    );
  }

  /// Every cached day, oldest first, as `yyyy-MM-dd` strings.
  Future<List<String>> availableDays() =>
      _powerbillRepository.getAvailableDays();

  /// Loads one day, from the cache when it is already there.
  ///
  /// Omitting [localDate] loads the publication zone's current tariff day —
  /// resolved from the data, never from the device clock.
  Future<void> fetchPowerbills({
    String? localDate,
    bool refresh = false,
    String? source,
  }) async {
    emit(PowerbillLoading());
    final day = localDate ?? await _powerbillRepository.currentTariffDay();

    if (!refresh && await _powerbillRepository.recordsExist(day)) {
      await localPowerbills(day);
      return;
    }

    final result = await _powerbillRepository.fetchByDate(
      day,
      source: source,
    );
    final error = result.$1;
    if (error != null) {
      emit(PowerbillError(error));
      return;
    }

    final powerbills = result.$2 ?? const <PowerbillEntity>[];
    emit(
      PowerbillLoaded(
        powerbills: powerbills,
        currentPowerbill: powerbills.currentAt(DateTime.now()),
        cheapestPowerbill: await localCheapestPowerbillToday(),
      ),
    );
  }

  /// The cheapest cached interval of the most recent cached day.
  Future<PowerbillEntity?> localCheapestPowerbillToday() =>
      _powerbillRepository.getCheapestPowerbillToday();

  /// Loads one day from the cache only.
  ///
  /// Omitting [localDate] uses the current tariff day.
  Future<void> localPowerbills([String? localDate]) async {
    emit(PowerbillLoading());
    final day = localDate ?? await _powerbillRepository.currentTariffDay();
    final powerbills = await _powerbillRepository.getPowerbillByDate(day);
    emit(
      PowerbillLoaded(
        powerbills: powerbills,
        currentPowerbill: powerbills.currentAt(DateTime.now()),
        cheapestPowerbill: await localCheapestPowerbillToday(),
      ),
    );
  }
}
