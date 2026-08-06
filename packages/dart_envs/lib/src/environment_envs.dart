import 'package:dart_envs/src/powerbill_environment.dart';

/// Which backend this build talks to, and how it was decided.
///
/// Split out because it is the one piece of configuration with a security
/// property attached: a release build must resolve to production whatever
/// defines it was handed.
mixin EnvironmentEnvs {
  /// Whether this is a release build.
  ///
  /// `kReleaseMode` is defined as exactly this, and using the constant
  /// directly keeps this package free of a Flutter dependency. It is still a
  /// compile-time constant, so the staging branch below is unreachable in a
  /// release build and the tree shaker drops it.
  static const bool isRelease = bool.fromEnvironment('dart.vm.product');

  /// The environment this build asked for. Ignored entirely in release.
  static const String _requestedEnvironment = String.fromEnvironment(
    'POWERBILL_ENV',
    defaultValue: 'production',
  );

  /// Where a `local` build points. Never consulted in release.
  static const String _localBaseUrl = String.fromEnvironment(
    'POWERBILL_LOCAL_URL',
  );

  /// The service this build talks to. No default: a hostname baked into
  /// source is one that ships in every binary whether that build wanted it or
  /// not, and a missing one should be a loud build-configuration error rather
  /// than a silent wrong host.
  static const String _productionBaseUrl = String.fromEnvironment(
    'POWERBILL_PRODUCTION_URL',
  );

  /// The staging service. Deliberately not passed to release builds at all —
  /// [resolveEnvironment] already refuses to select it, and leaving the define
  /// off keeps the host out of the shipped binary as well.
  static const String _stagingBaseUrl = String.fromEnvironment(
    'POWERBILL_STAGING_URL',
  );

  /// Which backend this build talks to.
  PowerbillEnvironment get environment => resolveEnvironment(
    isRelease: isRelease,
    requested: _requestedEnvironment,
  );

  /// The base URL for the application.
  ///
  /// The URLs come from defines, but *which* one is used does not: a release
  /// build resolves to production no matter what it was given. Defining the
  /// hosts and choosing between them are separate powers, and only the first
  /// belongs to the build.
  String get baseUrl => resolveBaseUrl(
    isRelease: isRelease,
    requested: _requestedEnvironment,
    localUrl: _localBaseUrl,
    productionUrl: _productionBaseUrl,
    stagingUrl: _stagingBaseUrl,
  );

  /// The app's Ed25519 signing key, base64, for the API's appauth check.
  ///
  /// Empty when the build was not given one, which is supported rather than
  /// broken: the client then sends no signature headers. Never committed —
  /// the private half belongs to whoever runs the API.
  String get appPrivateKey => const String.fromEnvironment('appPrivateKey');
}
