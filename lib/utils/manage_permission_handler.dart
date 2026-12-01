import 'dart:io' show Platform;
import 'package:device_info_plus/device_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class ManagePermissionHandler {
  static Future<void> requestAllPermissions() async {
    final List<Permission> permissionsToRequest = [];

    if (Platform.isIOS) {
      permissionsToRequest.addAll([
        Permission.photos,
        Permission.camera,
      ]);
    } else if (Platform.isAndroid) {
      final deviceInfo = DeviceInfoPlugin();
      final androidInfo = await deviceInfo.androidInfo;
      final sdkInt = androidInfo.version.sdkInt;

      if (sdkInt >= 33) {
        permissionsToRequest.add(Permission.photos);
      } else {
        permissionsToRequest.add(Permission.storage);
      }
      permissionsToRequest.add(Permission.camera);
    }

    final Map<Permission, PermissionStatus> statuses = await permissionsToRequest.request();

    for (final entry in statuses.entries) {
      if (entry.value.isDenied || entry.value.isPermanentlyDenied) {
        await openAppSettings();
        break; // Open settings once; no need to repeat.
      }
    }
  }

  /// Request only storage permission with backward compatibility
  static Future<bool> requestStoragePermission() async {
    if (!Platform.isAndroid) return true;

    final androidInfo = await DeviceInfoPlugin().androidInfo;
    final sdkInt = androidInfo.version.sdkInt;

    Permission permission = sdkInt >= 33
        ? Permission.photos
        : Permission.storage;

    final status = await permission.request();

    if (status.isGranted) return true;

    await openAppSettings();
    return false;
  }
}

