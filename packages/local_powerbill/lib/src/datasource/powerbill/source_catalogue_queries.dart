import 'package:drift/drift.dart';
import 'package:local_powerbill/src/database/powerbill_database.dart';
import 'package:local_powerbill/src/datasource/powerbill/powerbill_dao.dart';

/// Reads the series catalogue as it was last fetched.
extension SourceCatalogueQueries on PowerbillDao {
  /// The rows written by the newest catalogue fetch, or none.
  ///
  /// Stubs that only exist so a price can name its series carry no fetch
  /// time and are never returned. Neither is a series a later fetch no
  /// longer listed: it keeps its older fetch time, because deleting it would
  /// cascade to its cached prices.
  Future<List<PriceSourceEntity>> getFetchedSources() async {
    final newest = priceSources.fetchedAtMillis.max();
    final row = await (selectOnly(priceSources)..addColumns([newest])).get();
    final fetchedAt = row.firstOrNull?.read(newest) ?? 0;
    if (fetchedAt <= 0) return const [];
    return await (select(
      priceSources,
    )..where((s) => s.fetchedAtMillis.equals(fetchedAt))).get();
  }
}
