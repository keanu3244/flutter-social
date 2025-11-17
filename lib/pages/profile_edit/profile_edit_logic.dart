import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/error/app_exceptions.dart';

import '../../core/logger/app_logger.dart';
import '../../data/models/self_center_models.dart';
import '../../data/models/user_models.dart';
import '../../i18n/index.dart';
import '../../services/user_service.dart';
import '../../core/http/request/self_center.dart';
import '../../core/http/request/album.dart';

/// 我的资料编辑页 Logic
class ProfileEditLogic extends GetxController {
  final UserService _user = UserService.to;

  // 表单控制器
  late final TextEditingController nickController;
  late final TextEditingController avatarController;
  late final TextEditingController signatureController;
  late final TextEditingController birthController;

  // 性别：1 女；2 男（与后端一致）
  final RxInt gender = 2.obs;

  // 保存状态
  final RxBool saving = false.obs;

  // 相册
  final RxList<UserAlbum> albums = <UserAlbum>[].obs;
  final RxBool albumLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    final UserInfo? info = _user.userInfo;
    nickController = TextEditingController(text: info?.nick ?? '');
    avatarController = TextEditingController(text: info?.portrait ?? '');
    signatureController = TextEditingController(text: info?.description ?? '');
    birthController = TextEditingController(text: info?.birth ?? '');
    if (info?.gender != null) {
      gender.value = info!.gender!.code;
    }
  }

  @override
  void onReady() {
    super.onReady();
    // 页面准备就绪后加载相册
    loadAlbums();
  }

  @override
  void onClose() {
    nickController.dispose();
    avatarController.dispose();
    signatureController.dispose();
    birthController.dispose();
    super.onClose();
  }

  Future<void> save() async {
    if (!_user.isLoggedIn || _user.uid == null) {
      // 未授权提示改为 SmartDialog Toast
      SmartDialog.showToast(
        TranslationKeys.unauthorized.tr,
        displayTime: const Duration(seconds: 2),
      );
      return;
    }
    if (saving.value) return;
    saving.value = true;
    try {
      final UpdateInfoPayload payload = UpdateInfoPayload(
        birth: birthController.text.trim(),
        description: signatureController.text.trim(),
        gender: gender.value,
        nick: nickController.text.trim(),
        portrait: avatarController.text.trim(),
      );

      await SelfCenterRequest.updateUserInfo(uid: _user.uid!, info: payload);
      // 保存成功后刷新本地用户信息
      await _user.refreshUserInfo();
      // 使用 SmartDialog 弹出成功提示（替换原先的 Get.snackbar）
      SmartDialog.showToast(
        TranslationKeys.profileSaveSuccess.tr,
        displayTime: const Duration(seconds: 2),
      );
      // 成功后关闭当前页面
      Get.back(result: true);
    } on ServerException catch (e) {
      // 捕获业务错误，展示服务端返回的 message
      appLogger.w('更新资料失败(业务): ${e.message}');
      SmartDialog.showToast(
        e.message,
        displayTime: const Duration(seconds: 2),
      );
    } catch (e, s) {
      // 其他异常统一走异常处理器，尽量提取可读 message
      final ex = ExceptionHandler.handleError(e);
      appLogger.e('更新资料失败: ${ex.message}', e, s);
      SmartDialog.showToast(
        ex.message,
        displayTime: const Duration(seconds: 2),
      );
    } finally {
      saving.value = false;
    }
  }

  Future<void> loadAlbums() async {
    if (!_user.isLoggedIn || _user.uid == null) return;
    albumLoading.value = true;
    try {
      final res = await AlbumRequest.getAlbumList(uid: _user.uid!);
      albums.assignAll(res.albums);
    } catch (e, s) {
      final ex = ExceptionHandler.handleError(e);
      appLogger.e('获取相册失败: ${ex.message}', e, s);
      SmartDialog.showToast(
        ex.message,
        displayTime: const Duration(seconds: 2),
      );
    } finally {
      albumLoading.value = false;
    }
  }

  Future<void> addAlbumByUrl(String url) async {
    if (!_user.isLoggedIn || _user.uid == null) return;
    if (url.trim().isEmpty) return;
    try {
      await SelfCenterRequest.addAlbum(uid: _user.uid, urls: [url.trim()]);
      await loadAlbums();
    } catch (e, s) {
      // 交由调用方（View）处理错误提示，这里仅记录并回抛，避免重复弹窗
      appLogger.e('添加相册失败: $e', e, s);
      rethrow;
    }
  }

  Future<void> deleteAlbumAt(int index) async {
    if (index < 0 || index >= albums.length) return;
    if (!_user.isLoggedIn || _user.uid == null) return;
    try {
      // 后端删除按 pos 序号传递
      await SelfCenterRequest.deleteAlbum(pos: index, uid: _user.uid!);
      await loadAlbums();
    } catch (e, s) {
      final ex = ExceptionHandler.handleError(e);
      SmartDialog.showToast(ex.message, displayTime: const Duration(seconds: 2));
      appLogger.e('删除相册失败: ${ex.message}', e, s);
    }
  }
}
