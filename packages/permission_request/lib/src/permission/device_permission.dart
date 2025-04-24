part of 'device_permission_datasource.dart';

/// A class that implements the [DevicePermissionDatasource] interface
/// and provides methods to check and request permissions using the [permission_handler] package.
/// This class is a concrete implementation of the [DevicePermissionDatasource] interface.
/// It provides methods to check and request permissions using the [permission_handler] package.
/// It is used to interact with the device's permission system.
final class DevicePermission extends DevicePermissionDatasource {
  @override
  Future<bool> checkPermission(Permission permission) async {
    final permissionStatus = await permission.status;
    return switch (permissionStatus) {
      PermissionStatus.limited ||
      PermissionStatus.granted ||
      PermissionStatus.provisional =>
        true,
      PermissionStatus.denied ||
      PermissionStatus.permanentlyDenied ||
      PermissionStatus.restricted =>
        false,
    };
  }

  @override
  Future<PermissionStatus> requestPermission(Permission permission) =>
      permission.request();

  @override
  Future<void> requestPermissions({required List<Permission> kPermissions}) =>
      Future.forEach(kPermissions, (Permission element) => element.request());

  @override
  bool isGranted(PermissionStatus permissionStatus) =>
      switch (permissionStatus) {
        PermissionStatus.limited ||
        PermissionStatus.granted ||
        PermissionStatus.provisional =>
          true,
        PermissionStatus.denied ||
        PermissionStatus.permanentlyDenied ||
        PermissionStatus.restricted =>
          false,
      };
}
