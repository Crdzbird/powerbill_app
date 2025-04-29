import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:powerbill_repository/powerbill_repository.dart';

part 'powerbill_state.dart';

final class PowerbillCubit extends Cubit<PowerbillState> {
  PowerbillCubit(PowerbillRepository powerbillRepository)
    : _powerbillRepository = powerbillRepository,
      super(PowerbillLoading());

  final PowerbillRepository _powerbillRepository;
  int _indexHour = -1;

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
    if (current.hour == _indexHour) return;
    _indexHour = _powerbills.indexWhere(
      (powerbill) =>
          powerbill.start.isBefore(current) && powerbill.end.isAfter(current),
    );
    emit(
      PowerbillLoaded(
        powerbills: _powerbills,
        currentPowerbill: _powerbills[_indexHour],
        cheapestPowerbill: _cheapestPowerbill,
      ),
    );
  }

  Future<void> fetchPowerbills(DateTime date) async {
    emit(PowerbillLoading());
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
