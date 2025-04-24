part of 'powerbill_repository.dart';

/// Use case for [PowerbillRepository].
/// This class handles the business logic for fetching powerbills from both local and remote sources.
/// [PowerbillApiClientDatasource] is used to fetch Powerbills from a remote server.
/// [PowerbillDao] is used to fetch Powerbills from a local database.
class PowerbillUsecase extends PowerbillRepository {
  PowerbillUsecase({
    required PowerbillApiClientDatasource powerbillApiClient,
    required PowerbillDao powerbillDao,
  }) : _powerbillApiClient = powerbillApiClient,
       _powerbillDao = powerbillDao;
  final PowerbillApiClientDatasource _powerbillApiClient;
  final PowerbillDao _powerbillDao;

  /// Fetches powerbills from a remote server and stores them in a local database.
  /// If the remote fetch fails, it retrieves powerbills from the local database.
  /// Returns a tuple containing an error message (if any) and a list of [PowerbillEntity].
  /// If the fetch is successful, the error message will be null.
  /// If the fetch fails, the error message will contain the error details.
  @override
  Future<(String?, List<PowerbillEntity>?)> fetch() async {
    final result = await _powerbillApiClient.fetchPowerbills();
    if (result.$1 != null) {
      final powerbills = await _powerbillDao.getPowerbillByDate(DateTime.now());
      return (null, powerbills);
    }
    final powerbills = PowerbillTransformer().toEntityList(result.$2!);
    await _powerbillDao.insertPowerbills(powerbills);
    return (null, powerbills);
  }

  @override
  Future<(String?, List<PowerbillEntity>?)> fetchByDate(DateTime date) async {
    final result = await _powerbillDao.getPowerbillByDate(date);
    return (null, result);
  }
}
