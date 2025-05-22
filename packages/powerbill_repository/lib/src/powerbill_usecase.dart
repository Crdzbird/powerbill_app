part of 'powerbill_repository.dart';

/// Use case for [PowerbillRepository].
/// This class handles the logic for fetching powerbills from  local and remote.
/// [PowerbillApiClientDatasource] is used to fetch Powerbills from a server.
/// [PowerbillDao] is used to fetch Powerbills from a local database.
class PowerbillUsecase extends PowerbillRepository {
  PowerbillUsecase({
    required PowerbillApiClientDatasource powerbillApiClient,
    required PowerbillDao powerbillDao,
  }) : _powerbillApiClient = powerbillApiClient,
       _powerbillDao = powerbillDao;
  final PowerbillApiClientDatasource _powerbillApiClient;
  final PowerbillDao _powerbillDao;

  /// Fetches powerbills from a server and stores them in a local database.
  /// If the remote fetch fails, it retrieves powerbills from the  database.
  /// Returns a tuple containing an error message and list [PowerbillEntity].
  /// If the fetch is successful, the error message will be null.
  /// If the fetch fails, the error message will contain the error details.
  @override
  Future<(String?, List<PowerbillEntity>?)> fetch() async {
    final result = await _powerbillApiClient.fetchPowerbills();
    if (result.$1 != null) {
      final powerbills = await _powerbillDao.getPowerbillByDate(
        DateTime.now().toUtcNoTime(),
      );
      return (null, powerbills);
    }
    final powerbills = PowerbillTransformer().toEntityList(result.$2!);
    await _powerbillDao.insertPowerbills(powerbills);
    return (null, powerbills);
  }

  @override
  Future<(String?, List<PowerbillEntity>?)> fetchByDate(DateTime date) async {
    final result = await _powerbillApiClient.fetchPowerbillsByDate(date);
    if (result.$1 != null) {
      final powerbills = await _powerbillDao.getPowerbillByDate(
        DateTime.now().toUtcNoTime(),
      );
      return (null, powerbills);
    }
    final powerbills = PowerbillTransformer().toEntityList(result.$2!);
    await _powerbillDao.insertPowerbills(powerbills);
    return (null, powerbills);
  }

  @override
  Future<List<PowerbillEntity>> getPowerbillByDate(DateTime date) =>
      _powerbillDao.getPowerbillByDate(date);

  @override
  Future<bool> recordsExist(DateTime date) async {
    final result = await _powerbillDao.recordsExist(date);
    return result != null;
  }

  @override
  Future<PowerbillEntity?> getCheapestPowerbillToday() =>
      _powerbillDao.getCheapestPowerbillToday();

  @override
  Future<List<DateTime>> getAvailableDays() async {
    final result = await _powerbillDao.getUniqueDates();
    return result.map((e) {
      if (e == result.last) return e.toLastHourMinuteSecond();
      return e.toUtcNoTime();
    }).toList();
  }
}
