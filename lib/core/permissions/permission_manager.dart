import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import '../utils/device_info/device_info_utils.dart';

import '../../i18n/index.dart';
import '../../widgets/app_confirm_dialog.dart';

/// 权限使用场景，统一抽象常见的权限组合。
enum PermissionUsage { camera, microphone, mediaLibrary }

/// 全局权限请求工具，统一处理多权限申请与永久拒绝后的指引。
class PermissionManager {
  const PermissionManager._();

  /// 申请指定使用场景的权限。
  static Future<bool> ensureUsage(
    PermissionUsage usage, {
    BuildContext? context,
    bool showSettingsDialog = true,
  }) {
    return ensureUsages(
      usages: <PermissionUsage>[usage],
      context: context,
      showSettingsDialog: showSettingsDialog,
    );
  }

  /// 申请多个使用场景的权限集合。
  static Future<bool> ensureUsages({
    required List<PermissionUsage> usages,
    BuildContext? context,
    bool showSettingsDialog = true,
  }) {
    // Android 13+ 使用系统 Photo Picker 选择相册图片通常不再需要存储/媒体读取权限。
    // 若仅为“相册选择”场景，则直接放行，避免在 API 33+ 上请求无效权限导致始终失败。
    if (Platform.isAndroid && _isAndroid13OrAbove &&
        usages.contains(PermissionUsage.mediaLibrary)) {
      return Future<bool>.value(true);
    }

    final List<Permission> permissions = _mergePermissions(usages);
    return ensure(
      permissions: permissions,
      context: context,
      showSettingsDialog: showSettingsDialog,
    );
  }

  /// 申请指定权限；全部授予返回 true，否则返回 false。
  ///
  /// [permissions] 允许传入多个权限；若全部已授权则直接返回 true。
  /// [context] 可选，用于展示永久拒绝弹窗；若为空将尝试使用 `Get.context` 或 `Get.overlayContext`。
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

    if (context != null && !context.mounted) {
      return false;
    }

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

  /// 复用型：申请多个权限，失败时使用 AppConfirmDialog 引导去系统设置。
  /// - 默认不使用内部 AlertDialog，而是统一走项目弹窗样式。
  static Future<bool> ensureUsagesWithAppDialog({
    required List<PermissionUsage> usages,
    BuildContext? context,
  }) async {
    final bool granted = await ensureUsages(
      usages: usages,
      context: context,
      showSettingsDialog: false,
    );
    if (granted) return true;
    await AppConfirmDialog.show(
      title: TranslationKeys.permissionDialogTitle.tr,
      message: TranslationKeys.permissionDialogMessage.tr,
      confirmText: TranslationKeys.permissionDialogSettings.tr,
      closeText: TranslationKeys.commonCancel.tr,
      onConfirm: () async {
        try {
          await openAppSettings();
        } catch (_) {}
      },
      barrierDismissible: true,
    );
    return false;
  }

  /// 复用型：专用于“视频通话”场景的相机+麦克风权限申请。
  static Future<bool> ensureCallPermissions({BuildContext? context}) {
    return ensureUsagesWithAppDialog(
      usages: const [PermissionUsage.camera, PermissionUsage.microphone],
      context: context,
    );
  }

  static List<Permission> _mergePermissions(List<PermissionUsage> usages) {
    final Set<Permission> permissions = <Permission>{};
    for (final PermissionUsage usage in usages) {
      permissions.addAll(_permissionsForUsage(usage));
    }
    return permissions.toList(growable: false);
  }

  static List<Permission> _permissionsForUsage(PermissionUsage usage) {
    switch (usage) {
      case PermissionUsage.camera:
        return const <Permission>[Permission.camera];
      case PermissionUsage.microphone:
        return const <Permission>[Permission.microphone];
      case PermissionUsage.mediaLibrary:
        if (Platform.isIOS) {
          return const <Permission>[Permission.photos];
        }
        if (Platform.isAndroid) {
          // Android 13+ 已在 ensureUsages 中放行；这里返回旧版权限用于 API 32 及以下。
          return const <Permission>[Permission.storage];
        }
        return const <Permission>[Permission.storage];
    }
  }

  /// 是否为 Android 13+（API 33 及以上）。
  static bool get _isAndroid13OrAbove {
    try {
      final sdk = DeviceInfoUtils.allDeviceInfo?.androidInfo?.sdkInt;
      return (sdk != null && sdk >= 33);
    } catch (_) {
      return false;
    }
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
