import 'dart:convert';
import 'dart:typed_data';

import 'package:dart_envs/dart_envs.dart';
import 'package:dio/dio.dart';
import 'package:extensive_extensions/extensive_extensions.dart';
import 'package:local_isolate/local_isolate.dart';
import 'package:remote_powerbill/remote_powerbill.dart';
import 'package:remote_powerbill/src/client/list_decoders.dart';

part 'powerbill_api_client.dart';

/// A datasource that fetches PowerBill data from the remote API.
///
/// Every call returns an `(ApiError? error, T? success)` record — errors are
/// values, never thrown. Exactly one side is non-null.
///
/// Collection and single-resource calls return an [ApiEnvelope] rather than a
/// bare payload so callers keep access to `meta`, in particular `meta.source`
/// (which series these rows came from) and `meta.resolution`.
sealed class PowerbillApiClientDatasource {
  /// Fetches priced intervals.
  ///
  /// [date] is formatted `yyyy-MM-dd`; [localDate] is that same string passed
  /// straight through, and wins when both are given.
  ///
  /// [start] and [end] are sent as RFC 3339 **with an explicit offset**; one
  /// without an offset is rejected with a `400` rather than guessed at.
  Future<(ApiError? error, ApiEnvelope<List<Powerbill>>? success)>
  fetchPowerbills({
    String? source,
    DateTime? date,
    String? localDate,
    DateTime? start,
    DateTime? end,
    PriceResolutionEnum? resolution,
  });

  /// Fetches every priced interval for a single day.
  Future<(ApiError? error, ApiEnvelope<List<Powerbill>>? success)>
  fetchPowerbillsByDate(
    DateTime date, {
    String? source,
    PriceResolutionEnum? resolution,
  });

  /// Fetches every priced interval for a single `yyyy-MM-dd` day.
  ///
  /// Preferred over [fetchPowerbillsByDate] wherever the caller already holds
  /// a date string — it avoids round-tripping a calendar day through an
  /// instant just to format it back out again.
  Future<(ApiError? error, ApiEnvelope<List<Powerbill>>? success)>
  fetchPowerbillsByLocalDate(
    String localDate, {
    String? source,
    PriceResolutionEnum? resolution,
  });

  /// Fetches one interval by id. Errors with [ApiErrorCode.notFound] when the
  /// id is unknown.
  /// Starts an attestation.
  ///
  /// Returns `503` until attestation is configured server-side, which is a
  /// normal state rather than an error to surface: the app works unattested.
  Future<(ApiError? error, ApiEnvelope<AttestChallenge>? success)>
  attestChallenge();

  /// Exchanges a platform proof for an attestation token.
  ///
  /// [keyId] and [assertion] carry Apple's App Attest pair; [integrityToken]
  /// carries Play Integrity's. Exactly one platform's fields are populated.
  Future<(ApiError? error, ApiEnvelope<AttestToken>? success)> attestVerify({
    required String platform,
    required String challengeId,
    String? keyId,
    String? assertion,
    String? integrityToken,
  });

  /// Fetches the privacy policy for [language], falling back server-side to
  /// a language it does have.
  ///
  /// Returned as a raw map rather than a typed model: the shape belongs to
  /// `LegalDocument`, which lives in the UI package and parses tolerantly, and
  /// this layer has nothing useful to add to it.
  Future<(ApiError? error, ApiEnvelope<Map<String, dynamic>>? success)>
  fetchPrivacyPolicy({String? language});

  /// Fetches the terms of service for [language].
  Future<(ApiError? error, ApiEnvelope<Map<String, dynamic>>? success)>
  fetchTermsOfService({String? language});

  Future<(ApiError? error, ApiEnvelope<Powerbill>? success)> fetchPowerbillById(
    int id,
  );

  /// Fetches the price covering this instant.
  ///
  /// Errors with [ApiErrorCode.notFound] when no interval covers now — that
  /// means nothing has been ingested yet, not that something broke.
  Future<(ApiError? error, ApiEnvelope<Powerbill>? success)> fetchCurrentPrice({
    String? source,
  });

  /// Fetches the cheapest slot of a day.
  Future<(ApiError? error, ApiEnvelope<Powerbill>? success)>
  fetchCheapestPrice({String? source, DateTime? date});

  /// Fetches `count`, `min`, `max` and time-weighted `average` for a day.
  ///
  /// `min`/`max`/`average` come back null when the source published nothing.
  /// Null means no data, not zero.
  Future<(ApiError? error, ApiEnvelope<PriceStats>? success)> fetchPriceStats({
    String? source,
    DateTime? date,
  });

  /// Fetches one day's generation mix from `GET /api/generation`.
  ///
  /// Daily by nature rather than by choice: the publisher offers no hourly
  /// series, so nothing this returns can name a greenest hour.
  Future<(ApiError? error, ApiEnvelope<GenerationMix>? success)>
  fetchGenerationMix({DateTime? date});

  /// Fetches every source's aggregates side by side for a day.
  Future<(ApiError? error, ApiEnvelope<List<PriceStats>>? success)>
  fetchPriceComparison({DateTime? date});

  /// Fetches the available price series.
  Future<(ApiError? error, ApiEnvelope<List<PriceSource>>? success)>
  fetchSources();

  /// Fetches one series by code.
  Future<(ApiError? error, ApiEnvelope<PriceSource>? success)>
  fetchSourceByCode(String code);

  /// Triggers ingestion. `POST` — this was a `GET` on the old backend.
  Future<(ApiError? error, bool? success)> refresh();

  /// Creates or replaces this device's push subscription.
  ///
  /// [topics] is the **complete desired state**, not a delta: anything omitted
  /// is unsubscribed. Send the full list every time so the call stays
  /// idempotent and a retry is never a toggle.
  Future<(ApiError? error, ApiEnvelope<Subscription>? success)> subscribe({
    required String deviceToken,
    required Set<String> topics,
  });

  /// Reads this device's push subscription.
  Future<(ApiError? error, ApiEnvelope<Subscription>? success)>
  fetchSubscription(String deviceToken);

  /// Unsubscribes this device from everything. The API answers `204`.
  Future<(ApiError? error, bool? success)> unsubscribe(String deviceToken);

  /// Whether the backend reports itself healthy. `503` means degraded.
  Future<(ApiError? error, bool? success)> health();
}
