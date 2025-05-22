import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

part 'powerbill_state.dart';

final class PowerbillCubit extends Cubit<PowerbillState> {
  PowerbillCubit(PowerbillRepository powerbillRepository)
    : _powerbillRepository = powerbillRepository,
      super(PowerbillLoading());

  final PowerbillRepository _powerbillRepository;
  PowerbillEntity _tempPb = PowerbillEntity();

  List<PowerbillEntity> get _powerbills {
    if (state is PowerbillLoaded) {
      return (state as PowerbillLoaded).powerbills;
    }
    return [];
  }

  PowerbillEntity get _cheapestPowerbill {
    if (state is PowerbillLoaded) {
      return (state as PowerbillLoaded).cheapestPowerbill;
    }
    return PowerbillEntity();
  }

  Future<void> checkCurrentTariff(DateTime current) async {
    if (_tempPb.id != 0 && _tempPb.start.hour == current.hour) return;
    _tempPb = _powerbills.firstWhere(
      (powerbill) =>
          current.hour == powerbill.start.hour &&
          (current.hour <= powerbill.end.hour || powerbill.end.hour == 0),
      orElse: PowerbillEntity.new,
    );
    emit(
      PowerbillLoaded(
        powerbills: _powerbills,
        currentPowerbill: _tempPb,
        cheapestPowerbill: _cheapestPowerbill,
      ),
    );
  }

  Future<List<DateTime>> availableDays() =>
      _powerbillRepository.getAvailableDays();

  Future<void> fetchPowerbills(DateTime date, {bool refresh = false}) async {
    emit(PowerbillLoading());
    if (refresh) _tempPb = PowerbillEntity();
    final recordsExist = await _powerbillRepository.recordsExist(date);
    if (recordsExist) {
      await localPowerbills(date);
      return;
    }
    final result = await _powerbillRepository.fetchByDate(date);
    final localPowerbill =
        await _powerbillRepository.getCheapestPowerbillToday() ??
        PowerbillEntity();
    if (result.$1 != null) {
      emit(PowerbillError(result.$1!));
      return;
    }
    emit(
      PowerbillLoaded(
        powerbills: result.$2 ?? [],
        cheapestPowerbill: localPowerbill,
      ),
    );
  }

  Future<PowerbillEntity> localCheapestPowerbillToday() async {
    return await _powerbillRepository.getCheapestPowerbillToday() ??
        PowerbillEntity();
  }

  Future<void> localPowerbills(DateTime date) async {
    emit(PowerbillLoading());
    final result = await Future.wait([
      _powerbillRepository.getPowerbillByDate(date),
      localCheapestPowerbillToday(),
    ]);
    emit(
      PowerbillLoaded(
        powerbills: result[0] as List<PowerbillEntity>,
        cheapestPowerbill: result[1] as PowerbillEntity,
      ),
    );
  }
}
