part of 'powerbill_repository.dart';

extension on PowerbillUsecase {
  /// Cache first, and usually last: the interval covering [instant] already
  /// carries the tariff day it belongs to, and that string came from the API,
  /// so a device that has ever synced gets the right answer with no network
  /// call and keeps getting it offline.
  ///
  /// With nothing covering now the backend is asked, for the series this
  /// install reads, which knows the publication zone, and that warms the
  /// cache so the next call takes the first branch. Offline with an empty
  /// cache the device's own date is all that is left: right for users in
  /// Spain, which is everyone this app is for, and what the app did before
  /// this method existed, so a floor rather than a regression.
  Future<String> _resolveTariffDay(DateTime instant) async {
    final cached = await _powerbillDao.getPowerbillAt(
      instant,
      sourceCode: _code,
    );
    if (cached != null && cached.localDate.isNotEmpty) return cached.localDate;

    final result = await _powerbillApiClient.fetchCurrentPrice(source: _code);
    final row = result.$2?.data;
    if (row != null && row.localDate.isNotEmpty) {
      await _powerbillDao.insertPowerbill(_transformer.toEntity(row));
      return row.localDate;
    }

    return instant.asLocalDate;
  }
}
