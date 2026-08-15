import 'package:equatable/equatable.dart';

/// What the running build calls itself.
///
/// Two fields, because two is what anything reads: the version tile shows the
/// version, and the problem report carries both so a bug can be tied to a
/// build. It used to carry `appName`, `packageName`, `buildSignature` and
/// `installerStore` as well, which came free from `package_info_plus` and were
/// read nowhere.
final class LocalDevice extends Equatable {
  const LocalDevice({required this.version, required this.buildNumber});

  /// The build name, `1.2.3`.
  final String version;

  /// The build number, `45`.
  final String buildNumber;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [version, buildNumber];
}
