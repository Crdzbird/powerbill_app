import 'package:dart_envs/dart_envs.dart';
import 'package:dio/dio.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

part 'powerbill_api_client.dart';

/// A repository that fetches [Powerbill] from a remote server.
/// - [fetchPowerbill] fetches a [Powerbill].
sealed class PowerbillApiClientDatasource {
  Future<(String? error, List<Powerbill>? success)> fetchPowerbills();
}
