import 'dart:convert';

import 'package:equatable/equatable.dart';

final class LocalDevice extends Equatable {
  const LocalDevice({
    this.appName = '',
    this.packageName = '',
    this.version = '',
    this.buildNumber = '',
    this.buildSignature = '',
    this.installerStore,
  });

  factory LocalDevice.fromJson(dynamic data) {
    if (data == null) return const LocalDevice();
    if (data is String) {
      return LocalDevice.fromMap(json.decode(data) as Map<String, dynamic>);
    }
    if (data is Map<String, dynamic>) return LocalDevice.fromMap(data);
    return const LocalDevice();
  }

  factory LocalDevice.fromMap(Map<String, dynamic>? json) {
    if (json == null) return const LocalDevice();
    return LocalDevice(
      appName: json['appName'] as String? ?? '',
      packageName: json['packageName'] as String? ?? '',
      version: json['version'] as String? ?? '',
      buildNumber: json['buildNumber'] as String? ?? '',
      buildSignature: json['buildSignature'] as String? ?? '',
      installerStore: json['installerStore'] as String? ?? '',
    );
  }

  final String appName;
  final String packageName;
  final String version;
  final String buildNumber;
  final String buildSignature;
  final String? installerStore;

  String get toJson => json.encode(toMap);

  Map<String, dynamic> get toMap => {
    'appName': appName,
    'buildNumber': buildNumber,
    'packageName': packageName,
    'version': version,
    if (buildSignature.isNotEmpty) 'buildSignature': buildSignature,
    if (installerStore?.isNotEmpty ?? false) 'installerStore': installerStore,
  };

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [
    appName,
    packageName,
    version,
    buildNumber,
    buildSignature,
    installerStore,
  ];
}
