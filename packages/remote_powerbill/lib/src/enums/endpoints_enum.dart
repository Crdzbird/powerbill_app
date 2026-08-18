/// Every path the PowerBill API exposes.
///
/// `{key}` segments are filled in by `String.buildUrl(pathParams: …)`.
enum EndpointsEnum {
  /// Priced intervals. Query: `source`, `date`, `start`, `end`, `currency`,
  /// `resolution`.
  fetchPowerbills('/api/powerbills'),

  /// A single interval by id. `404` when the id is unknown.
  powerbillById('/api/powerbills/{id}'),

  /// The available price series.
  /// The privacy policy, as structured sections.
  ///
  /// Served by the API rather than bundled so it can be corrected without
  /// shipping a release — a policy that is wrong in the store is worse than
  /// one that takes a moment to load.
  legalPrivacy('/api/legal/privacy'),

  /// The terms of service, same shape as the privacy policy.
  legalTerms('/api/legal/terms'),

  /// Starts an attestation. Returns a challenge to bind a platform proof to.
  attestChallenge('/api/attest/challenge'),

  /// Exchanges a platform proof for a short-lived attestation token.
  attestVerify('/api/attest/verify'),

  sources('/api/sources'),

  /// A single series by code. `404` when the code is unknown.
  sourceByCode('/api/sources/{code}'),

  /// Triggers ingestion. **`POST`** — this was a `GET` on the old backend.
  refresh('/api/refresh'),

  /// The price covering this instant. One call for the home screen, instead
  /// of fetching a whole day and searching it.
  ///
  /// `404` when no interval covers now, which means nothing has been ingested
  /// yet rather than that something broke.
  currentPrice('/api/prices/current'),

  /// Today's cheapest slot.
  cheapestPrice('/api/prices/cheapest'),

  /// `count`, `min`, `max` and time-weighted `average` for a day.
  priceStats('/api/prices/stats'),

  /// Every source side by side, for a "PVPC vs wholesale" view.
  priceCompare('/api/prices/compare'),

  /// What the country's electricity was made from. Query: `date`.
  ///
  /// A whole day. The publisher has no hourly series for this, so nothing
  /// here can name a greenest hour.
  generation('/api/generation'),

  /// Reads, replaces or clears a device's push subscription.
  ///
  /// One path for all three. The device id used to sit in a path segment for
  /// the read and the delete, which put it in Cloud Run's request log and in
  /// anything in front of it — and on this API that id is a bearer credential:
  /// nothing binds a subscription to whoever created it. It travels as the
  /// `X-Device-Token` header now. There is deliberately no templated variant
  /// left to interpolate into.
  subscriptions('/api/subscriptions'),

  /// `200` healthy, `503` degraded.
  health('/health'),

  /// The hosted GDPR notice.
  gdpr('/public/gdpr/gdpr.html');

  const EndpointsEnum(this.path);

  /// The path, relative to the configured base URL.
  final String path;
}
