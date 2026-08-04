/// Which backend the app talks to.
enum PowerbillEnvironment {
  /// The service users reach. Refuses development-signed App Attest builds.
  production,

  /// Accepts the development AAGUID so a locally-signed build can be tested
  /// end to end. That is the whole reason it exists, and the whole reason a
  /// release build must never reach it.
  staging,

  /// A server on the developer's own machine or network.
  local,
}

/// The production service. One of exactly two places a `run.app` host appears.
const productionBaseUrl = 'https://powerbillnotifier-z7asbrd7oa-no.a.run.app';

/// The staging service. The other one.
const stagingBaseUrl =
    'https://powerbillnotifier-staging-107188077452.europe-southwest1.run.app';

/// Resolves the environment from the build mode and the requested name.
///
/// Pure on purpose. `kReleaseMode` cannot be forced inside a test, so the
/// decision lives here where it can be checked exhaustively, and the callers
/// do nothing but pass it the two facts.
///
/// ## Release ignores the request entirely
///
/// Not "warns", not "asserts in debug". A release build never reads the name,
/// so no combination of defines can point one at staging. Staging trusts a
/// class of build that production refuses; a release build talking to it would
/// be attesting against a server that accepts proofs from builds nobody
/// installs, and nothing would look wrong.
///
/// ## Anything unrecognised is production
///
/// An unset, empty or misspelt name is production rather than an error.
/// `POWERBILL_ENV=stagin` reaching staging would be a silent downgrade;
/// throwing would turn a typo into a crash on launch.
///
/// Matching is case-insensitive and trimmed. Case sensitivity would only turn
/// `STAGING` into a silent trip to production, which is safe but is exactly
/// the confusion this whole mechanism exists to prevent — and it cannot weaken
/// the release guarantee, which never reads the value at all.
PowerbillEnvironment resolveEnvironment({
  required bool isRelease,
  required String requested,
}) {
  if (isRelease) return PowerbillEnvironment.production;
  return switch (requested.trim().toLowerCase()) {
    'staging' => PowerbillEnvironment.staging,
    'local' => PowerbillEnvironment.local,
    _ => PowerbillEnvironment.production,
  };
}

/// The base URL for the resolved environment.
///
/// [localUrl] is only consulted for [PowerbillEnvironment.local], which a
/// release build can never resolve to. An empty one falls back to production:
/// asking for local without saying where should not produce a client pointed
/// at the empty string, which fails in a way nobody can read.
String resolveBaseUrl({
  required bool isRelease,
  required String requested,
  required String localUrl,
}) => switch (resolveEnvironment(isRelease: isRelease, requested: requested)) {
  PowerbillEnvironment.production => productionBaseUrl,
  PowerbillEnvironment.staging => stagingBaseUrl,
  PowerbillEnvironment.local => localUrl.trim().isEmpty
      ? productionBaseUrl
      : localUrl.trim(),
};
