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

  // 相册配置常量
  static const int maxAlbumCount = 9;

  // 表单字段（使用 RxString 统一状态管理）
  final RxString nick = ''.obs;
  final RxString avatar = ''.obs;
  final RxString signature = ''.obs;
  final RxString birth = ''.obs;

  // 性别（与后端 code 映射：female=1，male=2）
  final Rx<Gender> gender = Gender.male.obs;

  // 保存状态
  final RxBool saving = false.obs;

  // 相册
  final RxList<UserAlbum> albums = <UserAlbum>[].obs;
  final RxBool albumLoading = false.obs;
  final RxBool albumOperating = false.obs;

  @override
  void onInit() {
    super.onInit();
    final UserInfo? info = _user.userInfo;
    nick.value = info?.nick ?? '';
    avatar.value = info?.portrait ?? '';
    signature.value = info?.description ?? '';
    birth.value = info?.birth ?? '';
    if (info?.gender != null) {
      gender.value = info!.gender!;
    }
  }

  @override
  void onReady() {
    super.onReady();
    // 页面准备就绪后加载相册
    loadAlbums();
  }

  /// 统一的 Toast 提示
  void _showToast(String message) {
    SmartDialog.showToast(
      message,
      displayTime: const Duration(seconds: 2),
    );
  }

  /// 统一的错误处理
  void _handleError(String context, Object error, StackTrace stackTrace, {String? fallbackMessage}) {
    final ex = ExceptionHandler.handleError(error);
    final message = ex.message.isNotEmpty ? ex.message : (fallbackMessage ?? ex.message);
    appLogger.logger.e(
      '$context: $message',
      error: error,
      stackTrace: stackTrace,
    );
    _showToast(message);
  }

  Future<void> save() async {
    if (!_user.isLoggedIn.value || _user.uid == null) {
      _showToast(TranslationKeys.unauthorized.tr);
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
      _showToast(TranslationKeys.profileSaveSuccess.tr);
      // 成功后关闭当前页面
      Get.back(result: true);
    } catch (e, s) {
      _handleError('更新资料失败', e, s);
    } finally {
      saving.value = false;
    }
  }

  Future<void> loadAlbums() async {
    if (!_user.isLoggedIn.value || _user.uid == null) return;
    albumLoading.value = true;
    try {
      final res = await AlbumRequest.getAlbumList(uid: _user.uid!);
      albums.assignAll(res.albums);
    } catch (e, s) {
      _handleError('获取相册失败', e, s);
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
      appLogger.logger.e(
        '选择图片失败',
        error: e,
        stackTrace: s,
      );
      return null;
    }
  }

  /// 上传图片并返回 URL
  Future<String?> uploadImage(XFile file) async {
    try {
      SmartDialog.showLoading(msg: TranslationKeys.albumUploading.tr);

      final bytes = await file.readAsBytes();
      appLogger.logger.d('开始上传图片: ${file.name}, 大小: ${bytes.length} bytes');

      final response = await UploadRequest.uploadImage(
        bytes: bytes,
        fileName: file.name,
      );

      final uploadedUrl = UploadRequest.resolveUrl(response!);
      appLogger.logger.d('图片上传成功, URL: $uploadedUrl');

      SmartDialog.dismiss(status: SmartStatus.loading);
      return uploadedUrl;
    } catch (e, s) {
      await SmartDialog.dismiss(status: SmartStatus.loading);
      _handleError('上传图片失败', e, s, fallbackMessage: TranslationKeys.albumUploadFailed.tr);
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
    if (albumOperating.value) return;
    albumOperating.value = true;
    try {
      final url = await uploadImage(file);
      if (url != null && url.isNotEmpty) {
        await addAlbumByUrl(url);
      }
    } finally {
      albumOperating.value = false;
    }
  }

  Future<void> addAlbumByUrl(String url) async {
    if (!_user.isLoggedIn.value || _user.uid == null) return;
    if (url.trim().isEmpty) return;
    try {
      await SelfCenterRequest.addAlbum(uid: _user.uid, urls: [url.trim()]);
      await loadAlbums();
    } catch (e, s) {
      _handleError('添加相册失败', e, s);
    }
  }

  Future<void> deleteAlbumAt(int index) async {
    if (index < 0 || index >= albums.length) return;
    if (!_user.isLoggedIn.value || _user.uid == null) return;
    if (albumOperating.value) return;
    albumOperating.value = true;
    try {
      await SelfCenterRequest.deleteAlbum(pos: index, uid: _user.uid!);
      await loadAlbums();
    } catch (e, s) {
      _handleError('删除相册失败', e, s);
    } finally {
      albumOperating.value = false;
    }
  }
}
