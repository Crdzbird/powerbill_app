part of 'device_permission_datasource.dart';

/// A class that implements the [DevicePermissionDatasource] interface
final class DevicePermission extends DevicePermissionDatasource {
  @override
  Future<bool> checkPermission(Permission permission) async {
    final permissionStatus = await permission.status;
    return switch (permissionStatus) {
      PermissionStatus.limited ||
      PermissionStatus.granted ||
      PermissionStatus.provisional => true,
      PermissionStatus.denied ||
      PermissionStatus.permanentlyDenied ||
      PermissionStatus.restricted => false,
    };
  }

  @override
  Future<PermissionStatus> requestPermission(Permission permission) =>
      permission.request();

  @override
  Future<void> requestPermissions({required List<Permission> kPermissions}) =>
      Future.forEach(kPermissions, (Permission element) => element.request());

  @override
  Future<bool> openSettings() => openAppSettings();

  @override
  bool isGranted(PermissionStatus permissionStatus) =>
      switch (permissionStatus) {
        PermissionStatus.limited ||
        PermissionStatus.granted ||
        PermissionStatus.provisional => true,
        PermissionStatus.denied ||
        PermissionStatus.permanentlyDenied ||
        PermissionStatus.restricted => false,
      };

  @override
  Future<List<bool>> checkPermissions(List<Permission> permissions) async {
    final result = await Future.wait(
      permissions.map((permission) => permission.status),
    );
    return result.map((status) => status.isGranted).toList();
  }
}
