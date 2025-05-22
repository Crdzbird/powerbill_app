import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_repository/src/transforms/powerbill/powerbill_transformer.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

part 'powerbill_usecase.dart';

/// A repository that fetches [PowerbillEntity] from a remote server.
/// - [fetch] fetches a [PowerbillEntity].
sealed class PowerbillRepository {
  /// Fetches a [PowerbillEntity] from a remote server.
  Future<(String? error, List<PowerbillEntity>? data)> fetch();

  /// Fetches a [PowerbillEntity] from a remote server by date.
  Future<(String? error, List<PowerbillEntity>? data)> fetchByDate(
    DateTime date,
  );

  /// Fetches a [PowerbillEntity] from a local database.
  /// - [PowerbillDao] is used to fetch the data.
  Future<List<PowerbillEntity>> getPowerbillByDate(DateTime date);

  /// Checks if records exist for a given date.
  /// Returns true if records exist, false otherwise.
  /// - [date] is the date to check for records.
  Future<bool> recordsExist(DateTime date);

  /// Fetches the cheapest [PowerbillEntity] from a local database.
  /// - [PowerbillDao] is used to fetch the data.
  /// Returns the cheapest [PowerbillEntity] for today.
  Future<PowerbillEntity?> getCheapestPowerbillToday();

  /// Fetches every available day from a local database.
  Future<List<DateTime>> getAvailableDays();
}
