part of 'local_package_info_datasource.dart';

final class LocalPackageInfo extends LocalPackageInfoDatasource {
  LocalPackageInfo(PackageInfo packageInfo) : _packageInfo = packageInfo;
  final PackageInfo _packageInfo;

  @override
  LocalDevice localDevice() => LocalDevice.fromMap(_packageInfo.data);
}
