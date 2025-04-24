import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_repository/src/transforms/powerbill/powerbill_transformer.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

part 'powerbill_usecase.dart';

/// A repository that fetches [PowerbillEntity] from a remote server.
/// - [fetch] fetches a [PowerbillEntity].
sealed class PowerbillRepository {
  /// Fetches a [PowerbillEntity] from a remote server.
  Future<(String? error, List<PowerbillEntity>? data)> fetch();

  Future<(String? error, List<PowerbillEntity>? data)> fetchByDate(
    DateTime date,
  );
}
