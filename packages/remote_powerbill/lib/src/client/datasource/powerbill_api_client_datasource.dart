import 'package:dart_envs/dart_envs.dart';
import 'package:dio/dio.dart';
import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:remote_powerbill/remote_powerbill.dart';
import 'package:remote_powerbill/src/extension/dio_extension.dart';

part 'powerbill_api_client.dart';

/// A repository that fetches [Powerbill] from a remote server.
/// - [fetchPowerbills] fetches a List of [Powerbill].
/// - [fetchPowerbillsByDate] fetches a List of [Powerbill] by date.
sealed class PowerbillApiClientDatasource {
  Future<(String? error, List<Powerbill>? success)> fetchPowerbills();
  Future<(String? error, List<Powerbill>? success)> fetchPowerbillsByDate(
    DateTime date,
  );
}
