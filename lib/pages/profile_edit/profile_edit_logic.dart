import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inke_1v1_demo/core/error/app_exceptions.dart';

import '../../core/logger/app_logger.dart';
import '../../core/http/request/upload.dart';
import '../../data/models/self_center_models.dart';
import '../../data/models/user_models.dart';
import '../../i18n/index.dart';
import '../../services/user_service.dart';
import '../../core/http/request/self_center.dart';
import '../../core/http/request/album.dart';

/// 我的资料编辑页 Logic
class ProfileEditLogic extends GetxController {
  final UserService _user = UserService.to;

  // 图片上传配置常量
  static const double _imageMaxWidth = 1920;
  static const double _imageMaxHeight = 1920;
  static const int _imageQuality = 85;

  // 表单字段（使用 RxString 统一状态管理）
  final RxString nick = ''.obs;
  final RxString avatar = ''.obs;
  final RxString signature = ''.obs;
  final RxString birth = ''.obs;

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
    nick.value = info?.nick ?? '';
    avatar.value = info?.portrait ?? '';
    signature.value = info?.description ?? '';
    birth.value = info?.birth ?? '';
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

  Future<void> save() async {
    if (!_user.isLoggedIn || _user.uid == null) {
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
        birth: birth.value.trim(),
        description: signature.value.trim(),
        gender: gender.value,
        nick: nick.value.trim(),
        portrait: avatar.value.trim(),
      );

      await SelfCenterRequest.updateUserInfo(uid: _user.uid!, info: payload);
      // 保存成功后刷新本地用户信息
      await _user.refreshUserInfo();
      SmartDialog.showToast(
        TranslationKeys.profileSaveSuccess.tr,
        displayTime: const Duration(seconds: 2),
      );
      // 成功后关闭当前页面
      Get.back(result: true);
    } on ServerException catch (e) {
      appLogger.w('更新资料失败(业务): ${e.message}');
      SmartDialog.showToast(
        e.message,
        displayTime: const Duration(seconds: 2),
      );
    } catch (e, s) {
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

  /// 选择图片（相册或相机）
  Future<XFile?> pickImage(ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      return await picker.pickImage(
        source: source,
        maxWidth: _imageMaxWidth,
        maxHeight: _imageMaxHeight,
        imageQuality: _imageQuality,
      );
    } catch (e, s) {
      appLogger.e('选择图片失败', e, s);
      return null;
    }
  }

  /// 上传图片并返回 URL
  Future<String?> uploadImage(XFile file) async {
    try {
      SmartDialog.showLoading(msg: TranslationKeys.albumUploading.tr);

      final bytes = await file.readAsBytes();
      appLogger.d('开始上传图片: ${file.name}, 大小: ${bytes.length} bytes');

      final response = await UploadRequest.uploadImage(
        bytes: bytes,
        fileName: file.name,
      );

      final uploadedUrl = UploadRequest.resolveUrl(response!);
      appLogger.d('图片上传成功, URL: $uploadedUrl');

      SmartDialog.dismiss(status: SmartStatus.loading);
      return uploadedUrl;
    } on ServerException catch (e) {
      await SmartDialog.dismiss(status: SmartStatus.loading);
      SmartDialog.showToast(e.message);
      appLogger.e('上传图片失败: $e');
      return null;
    } catch (e, s) {
      SmartDialog.dismiss(status: SmartStatus.loading);
      final ex = ExceptionHandler.handleError(e);
      SmartDialog.showToast(
        ex.message.isNotEmpty ? ex.message : TranslationKeys.albumUploadFailed.tr,
      );
      appLogger.e('上传图片失败: ${ex.message}', e, s);
      return null;
    }
  }

  /// 更新头像
  Future<void> updateAvatar(XFile file) async {
    final url = await uploadImage(file);
    if (url != null && url.isNotEmpty) {
      avatar.value = url;
    }
  }

  /// 上传并添加相册照片
  Future<void> uploadAndAddPhoto(XFile file) async {
    final url = await uploadImage(file);
    if (url != null && url.isNotEmpty) {
      await addAlbumByUrl(url);
    }
  }

  Future<void> addAlbumByUrl(String url) async {
    if (!_user.isLoggedIn || _user.uid == null) return;
    if (url.trim().isEmpty) return;
    try {
      await SelfCenterRequest.addAlbum(uid: _user.uid, urls: [url.trim()]);
      await loadAlbums();
    } catch (e, s) {
      final ex = ExceptionHandler.handleError(e);
      SmartDialog.showToast(ex.message, displayTime: const Duration(seconds: 2));
      appLogger.e('添加相册失败: ${ex.message}', e, s);
    }
  }

  Future<void> deleteAlbumAt(int index) async {
    if (index < 0 || index >= albums.length) return;
    if (!_user.isLoggedIn || _user.uid == null) return;
    try {
      await SelfCenterRequest.deleteAlbum(pos: index, uid: _user.uid!);
      await loadAlbums();
    } catch (e, s) {
      final ex = ExceptionHandler.handleError(e);
      SmartDialog.showToast(ex.message, displayTime: const Duration(seconds: 2));
      appLogger.e('删除相册失败: ${ex.message}', e, s);
    }
  }
}
