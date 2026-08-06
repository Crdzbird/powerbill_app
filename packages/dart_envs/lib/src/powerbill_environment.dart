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
/// Every URL is a parameter rather than a constant in this file. They used to
/// be hardcoded here, which put two live hostnames in source control and in
/// every binary regardless of which one that build was for — a release IPA
/// carried the staging host it must never reach. Passing them in also makes
/// this function wholly pure, so the tests stop asserting against the real
/// production hostname.
///
/// [localUrl] is only consulted for [PowerbillEnvironment.local], which a
/// release build can never resolve to. An empty one falls back to production:
/// asking for local without saying where should not produce a client pointed
/// at the empty string, which fails in a way nobody can read.
///
/// A **release** build with no [productionUrl] is misconfigured beyond
/// rescue, and says so rather than shipping a client pointed at the empty
/// string. Debug and test builds get the empty string instead: they are
/// routinely run without any defines at all, and a throw there would turn a
/// config gap into a crash in whatever unrelated code happened to ask.
/// `tool/release.sh` refuses to build without it, which is where the
/// guarantee belongs.
String resolveBaseUrl({
  required bool isRelease,
  required String requested,
  required String localUrl,
  required String productionUrl,
  required String stagingUrl,
}) {
  final production = productionUrl.trim();
  if (production.isEmpty && isRelease) {
    throw StateError(
      'No production base URL. Pass --dart-define POWERBILL_PRODUCTION_URL '
      'when building; see tool/release.sh.',
    );
  }
  return switch (
    resolveEnvironment(isRelease: isRelease, requested: requested)
  ) {
    PowerbillEnvironment.production => production,
    // Falls back rather than throwing: a build that asked for staging without
    // being given one should reach the safe service, not fail to launch.
    PowerbillEnvironment.staging => stagingUrl.trim().isEmpty
        ? production
        : stagingUrl.trim(),
    PowerbillEnvironment.local => localUrl.trim().isEmpty
        ? production
        : localUrl.trim(),
  };
}
