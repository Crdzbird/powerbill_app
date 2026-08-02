import 'package:permission_handler/permission_handler.dart';

part 'device_permission.dart';

/// Sealed class representing a permission repository.
sealed class DevicePermissionDatasource {
  /// Requests multiple permissions.
  ///
  /// Returns a [Future] that completes with a [Map] of [Permission]s and
  /// their corresponding [PermissionStatus].
  Future<void> requestPermissions({required List<Permission> kPermissions});

  /// Requests a single permission.
  ///
  /// Returns a [Future] that completes with the [PermissionStatus] of the
  /// requested permission.
  Future<PermissionStatus> requestPermission(Permission permission);

  /// Checks if a permission is granted.
  ///
  /// Returns a [Future] that completes with a [bool] indicating whether the
  /// permission is granted or not.
  Future<bool> checkPermission(Permission permission);

  Future<List<bool>> checkPermissions(List<Permission> permissions);

  /// Opens the app settings.
  Future<bool> openSettings();

  bool isGranted(PermissionStatus permissionStatus);
}
