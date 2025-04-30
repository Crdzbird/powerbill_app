import 'package:local_package_info/src/models/local_device.dart';
import 'package:package_info_plus/package_info_plus.dart';

part 'local_package_info.dart';

sealed class LocalPackageInfoDatasource {
  LocalDevice localDevice();
}
