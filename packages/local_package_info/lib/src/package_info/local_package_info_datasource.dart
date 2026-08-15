import 'package:flutter/services.dart';
import 'package:local_package_info/src/models/local_device.dart';

part 'local_package_info.dart';

sealed class LocalPackageInfoDatasource {
  LocalDevice localDevice();
}
