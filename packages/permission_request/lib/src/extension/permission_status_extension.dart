import 'package:permission_handler/permission_handler.dart';

/// Extension on [PermissionStatus] to provide additional functionality.
extension PermissionStatusExtension on PermissionStatus {
  /// Checks if the permission status is granted.
  bool get hasGranted => switch (this) {
    PermissionStatus.limited ||
    PermissionStatus.granted ||
    PermissionStatus.provisional => true,
    PermissionStatus.denied ||
    PermissionStatus.permanentlyDenied ||
    PermissionStatus.restricted => false,
  };

  bool get hasPermanentlyDenied => switch (this) {
    PermissionStatus.permanentlyDenied => true,
    PermissionStatus.denied ||
    PermissionStatus.granted ||
    PermissionStatus.limited ||
    PermissionStatus.provisional ||
    PermissionStatus.restricted => false,
  };
}
