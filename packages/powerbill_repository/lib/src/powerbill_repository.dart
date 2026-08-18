import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_repository/src/transforms/powerbill/powerbill_transformer.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

part 'powerbill_usecase.dart';
part 'settled_range.dart';
part 'source_selection.dart';

/// Reads priced intervals, remote-first with a local cache behind it.
///
/// Days are addressed by a plain `yyyy-MM-dd` string rather than a
/// [DateTime]. A calendar day is not an instant: modelling it as one is what
/// made devices west of Madrid render the previous day.
sealed class PowerbillRepository {
  /// The tariff day currently in effect, as `yyyy-MM-dd`.
  ///
  /// **Always use this instead of `DateTime.now().asLocalDate`.** The tariff
  /// day is the *publication zone's* calendar day, and the client has no
  /// named-timezone support by design — `DateTime.now()` gives the device's
  /// day, which is the wrong one for anyone outside Spain around midnight. At
  /// 20:00 in New York it is already tomorrow in Madrid.
  ///
  /// Resolved from data rather than computed: the interval covering this
  /// instant declares the day it belongs to, and that value came from the API.
  ///
  /// [now] is only used to pick that covering interval; it never determines
  /// the answer on its own unless nothing at all is known.
  Future<String> currentTariffDay({DateTime? now});

  /// Fetches today's intervals, falling back to the cache when the network
  /// fails.
  Future<(ApiError? error, List<PowerbillEntity>? data)> fetch({
    String? source,
    PriceResolutionEnum? resolution,
  });

  /// Fetches one day's intervals, falling back to the cache.
  Future<(ApiError? error, List<PowerbillEntity>? data)> fetchByDate(
    String localDate, {
    String? source,
    PriceResolutionEnum? resolution,
  });

  /// Fetches every interval between two tariff days, inclusive.
  ///
  /// One request for a whole month, which also warms the cache so tapping into
  /// any day afterwards is instant and works offline.
  ///
  /// The API's range parameters are absolute instants, and the client has no
  /// way to know the publication zone's offset — so the request deliberately
  /// over-fetches by a day at each end and the results are then filtered on
  /// the `local_date` the API itself returned. No offset is ever guessed.
  Future<(ApiError? error, List<PowerbillEntity>? data)> fetchRange({
    required String fromLocalDate,
    required String toLocalDate,
    String? source,
  });

  /// Reads one day's intervals from the cache only.
  Future<List<PowerbillEntity>> getPowerbillByDate(String localDate);

  /// Whether the cache holds anything for [localDate].
  Future<bool> recordsExist(String localDate);

  /// How many intervals the cache holds for [localDate].
  ///
  /// Use this rather than assuming 24 — the wholesale series publishes 96 and
  /// the Spanish DST days have 23 and 25.
  Future<int> countForDate(String localDate);

  /// The cheapest cached interval of the most recent cached day.
  Future<PowerbillEntity?> getCheapestPowerbillToday();

  /// Every cached day, oldest first, as `yyyy-MM-dd` strings.
  Future<List<String>> getAvailableDays();

  /// The interval covering right now.
  ///
  /// Asks the API first — one call instead of fetching a whole day and
  /// searching it — and falls back to scanning the cache when offline.
  Future<(ApiError? error, PowerbillEntity? data)> currentPrice({
    String? source,
  });

  /// A day's `count`, `min`, `max` and time-weighted `average`.
  ///
  /// `min`/`max`/`average` are null when the source published nothing. Null
  /// means no data, not zero.
  Future<(ApiError? error, PriceStats? data)> statsFor(
    String localDate, {
    String? source,
  });

  /// Every source's aggregates side by side, for a "PVPC vs wholesale" view.
  Future<(ApiError? error, List<PriceStats>? data)> compareSources(
    String localDate,
  );

  /// The price series the backend offers.
  Future<(ApiError? error, List<PriceSource>? data)> sources();

  /// What the country's electricity was made from on [localDate].
  ///
  /// A whole day, because the publisher has no hourly series for it. Nothing
  /// this returns can rank the hours of a day against each other.
  Future<(ApiError? error, GenerationMix? data)> generationMix(
    String localDate,
  );

  /// Kicks the backend into re-ingesting.
  Future<(ApiError? error, bool? data)> refresh();

  /// Replaces this device's push subscription with [topics].
  ///
  /// [topics] is the complete desired state, not a delta.
  Future<(ApiError? error, Subscription? data)> setSubscription({
    required String deviceToken,
    required Set<String> topics,
  });

  /// Reads this device's push subscription.
  Future<(ApiError? error, Subscription? data)> getSubscription(
    String deviceToken,
  );

  /// Unsubscribes this device from every topic.
  Future<(ApiError? error, bool? data)> clearSubscription(String deviceToken);
}
