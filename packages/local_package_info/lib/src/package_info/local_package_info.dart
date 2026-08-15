part of 'local_package_info_datasource.dart';

/// The version, read from the binary rather than asked for.
///
/// ## Why this stopped being a plugin
///
/// It used to wrap `package_info_plus`, whose `fromPlatform()` is a platform
/// channel round trip that every entrypoint awaited before the first frame,
/// for two strings.
///
/// Flutter 3.47 exposes `appBuildName` and `appBuildNumber` as compile-time
/// constants, filled from the `--build-name` and `--build-number` the build
/// actually received. So the await is gone, and with it the dependency.
///
/// The better reason is that a constant compiled into the binary cannot
/// disagree with it. This repository has been bitten by that: the Makefile's
/// own header records a version that read 0.1.0 in one file, 1.0.31 in
/// another and 1.0.0 in the pubspec, and a build made from either of the first
/// two would have reported a version nothing else agreed with.
///
/// Empty rather than null when a build supplies neither, which only happens
/// when the pubspec has no `version` field at all. A version row reading
/// nothing is better than one that throws.
final class LocalPackageInfo extends LocalPackageInfoDatasource {
  @override
  LocalDevice localDevice() => const LocalDevice(
    version: appBuildName ?? '',
    buildNumber: appBuildNumber ?? '',
  );
}
