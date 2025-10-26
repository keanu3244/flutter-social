import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../i18n/index.dart';

/// 全局权限请求工具，统一处理多权限申请与永久拒绝后的指引。
class PermissionManager {
  const PermissionManager._();

  /// 申请指定权限；全部授予返回 true，否则返回 false。
  ///
  /// [permissions] 允许传入多个权限；若全部已授权则直接返回 true。
  /// [context] 可选，用于展示永久拒绝弹窗；若为空将尝试使用 `Get.context` 或 `Get.overlayContext`。
  /// [rationale] 可选，展示在永久拒绝提示中的详细说明。
  /// [showSettingsDialog] 控制永久拒绝时是否弹出引导弹窗。
  static Future<bool> ensure({
    required List<Permission> permissions,
    BuildContext? context,
    bool showSettingsDialog = true,
  }) async {
    if (permissions.isEmpty) return true;

    final Map<Permission, PermissionStatus> initialStatuses =
        <Permission, PermissionStatus>{};
    final List<Permission> needRequest = <Permission>[];

    for (final Permission permission in permissions) {
      final PermissionStatus status = await permission.status;
      initialStatuses[permission] = status;
      if (!status.isGranted) {
        needRequest.add(permission);
      }
    }

    if (needRequest.isEmpty) {
      return true;
    }

    final Map<Permission, PermissionStatus> requestResult = await needRequest
        .request();

    bool allGranted = true;
    bool hasPermanentlyDenied = false;
    for (final Permission permission in permissions) {
      final PermissionStatus? current =
          requestResult[permission] ?? initialStatuses[permission];
      if (current == null || !current.isGranted) {
        allGranted = false;
      }
      if (current != null && current.isPermanentlyDenied) {
        hasPermanentlyDenied = true;
      }
    }

    if (allGranted) {
      return true;
    }

    if (hasPermanentlyDenied && showSettingsDialog) {
      final BuildContext? dialogContext = _resolveContext(context);
      if (dialogContext != null) {
        await _showSettingsDialog(dialogContext);
      }
    }

    return false;
  }

  static BuildContext? _resolveContext(BuildContext? context) {
    if (context != null && context.mounted) return context;
    final BuildContext? overlayContext = Get.overlayContext;
    if (overlayContext != null && overlayContext.mounted) {
      return overlayContext;
    }
    final BuildContext? currentContext = Get.context;
    if (currentContext != null && currentContext.mounted) {
      return currentContext;
    }
    return null;
  }

  static Future<void> _showSettingsDialog(BuildContext context) async {
    final bool? openSettings = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(TranslationKeys.permissionDialogTitle.tr),
          content: Text(TranslationKeys.permissionDialogMessage.tr),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(TranslationKeys.commonCancel.tr),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(TranslationKeys.permissionDialogSettings.tr),
            ),
          ],
        );
      },
    );

    if (openSettings == true) {
      await openAppSettings();
    }
  }
}
