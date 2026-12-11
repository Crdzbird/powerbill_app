/// Every path the PowerBill API exposes.
///
/// `{key}` segments are filled in by `String.buildUrl(pathParams: ...)`.
/// [signed] marks the routes the server admits only with a device signature;
/// the signing interceptor signs those and leaves the rest alone.
enum EndpointsEnum {
  /// Priced intervals. Query: `source`, `date`, `start`, `end`, `currency`,
  /// `resolution`.
  fetchPowerbills('/api/powerbills', signed: true),

  /// A single interval by id. `404` when the id is unknown.
  powerbillById('/api/powerbills/{id}', signed: true),

  /// The privacy policy, as structured sections. Served by the API so it can
  /// be corrected without shipping a release.
  legalPrivacy('/api/legal/privacy'),

  /// The terms of service, same shape as the privacy policy.
  legalTerms('/api/legal/terms'),

  /// Starts a device-key registration. Returns a challenge to bind the
  /// platform proof and the key to.
  attestChallenge('/api/attest/challenge'),

  /// Registers the device key with a platform proof.
  attestVerify('/api/attest/verify'),

  /// The available price series.
  sources('/api/sources', signed: true),

  /// A single series by code. `404` when the code is unknown.
  sourceByCode('/api/sources/{code}', signed: true),

  /// Triggers ingestion. A `POST`, guarded on the server by a machine token.
  refresh('/api/refresh'),

  /// The price covering this instant. `404` when nothing has been ingested
  /// for now yet.
  currentPrice('/api/prices/current', signed: true),

  /// Today's cheapest slot.
  cheapestPrice('/api/prices/cheapest', signed: true),

  /// `count`, `min`, `max` and time-weighted `average` for a day.
  priceStats('/api/prices/stats', signed: true),

  /// Every source side by side, for a "PVPC vs wholesale" view.
  priceCompare('/api/prices/compare', signed: true),

  /// What the country's electricity was made from, for a whole day. Query:
  /// `date`.
  generation('/api/generation', signed: true),

  /// `200` healthy, `503` degraded.
  health('/health'),

  /// The hosted GDPR notice.
  gdpr('/public/gdpr/gdpr.html');

  const EndpointsEnum(this.path, {this.signed = false});

  /// The path, relative to the configured base URL.
  final String path;

  /// Whether the server demands a device signature on this route.
  final bool signed;
}
