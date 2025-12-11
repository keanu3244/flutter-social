import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../../../core/error/app_exceptions.dart';
import '../../../core/http/request/upload.dart' as upload_req;
import '../../../core/logger/app_logger.dart';
import '../../../core/permissions/permission_manager.dart';
import '../../../core/utils/toast_util.dart';
import '../../../constants/recharge_from.dart';
import '../../../data/models/im_local_models.dart';
import '../../../data/models/upload_models.dart';
import '../../../features/call/domain/call_state.dart';
import '../../../features/call/service/call_service.dart';
import '../../../i18n/index.dart';
import '../../../services/im_facade.dart';
import '../../../services/user_service.dart';
import '../../../widgets/coin_store_bottom_sheet.dart';
import '../chat_arguments.dart';
import '../chat_feedback_service.dart';
import '../chat_state.dart';

/// 聊天图片消息控制器
///
/// 负责图片选择、上传、发送和重试等操作。
/// 从 ChatLogic 中拆分出来，降低单个类的职责。
class ChatImageMessageController {
  ChatImageMessageController({
    required ImFacade imFacade,
    required ChatFeedbackService feedback,
    required ChatState state,
    required ChatArguments args,
    required String contactKey,
    required int peerUid,
    required num? Function() getContactId,
    required Future<bool> Function(List<PermissionUsage>) ensureUsages,
    required void Function() scrollToBottom,
    ImagePicker? imagePicker,
  })  : _imFacade = imFacade,
        _feedback = feedback,
        _state = state,
        _args = args,
        _contactKey = contactKey,
        _peerUid = peerUid,
        _getContactId = getContactId,
        _ensureUsages = ensureUsages,
        _scrollToBottom = scrollToBottom,
        _imagePicker = imagePicker ?? ImagePicker();

  final ImFacade _imFacade;
  final ChatFeedbackService _feedback;
  final ChatState _state;
  final ChatArguments _args;
  final String _contactKey;
  final int _peerUid;
  final num? Function() _getContactId;
  final Future<bool> Function(List<PermissionUsage>) _ensureUsages;
  final void Function() _scrollToBottom;
  final ImagePicker _imagePicker;

  /// 检查是否处于通话中，如果是则显示提示并返回 true
  bool _checkCallBusy() {
    if (CallService.to.state != CallState.idle) {
      ToastUtil.showImmediate(TranslationKeys.callBusyNoOperation.tr);
      return true;
    }
    return false;
  }

  /// 调用系统相机拍照并发送图片消息。
  Future<void> takePhotoAndSend({bool requirePermission = true}) async {
    // 通话中禁止拍照
    if (_checkCallBusy()) return;

    if (requirePermission) {
      final bool granted = await _ensureUsages(const <PermissionUsage>[
        PermissionUsage.camera,
      ]);
      if (!granted) return;
    }

    try {
      final XFile? file = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1920,
      );
      if (file == null) return;
      await sendImageMessage(file);
    } catch (e, s) {
      appLogger.logger.e(
        '拍照发送失败: $e',
        error: e,
        stackTrace: s,
      );
      _feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 从相册选择图片并发送。
  Future<void> pickImageAndSend({bool requirePermission = true}) async {
    // 通话中禁止选择相册
    if (_checkCallBusy()) return;

    if (requirePermission) {
      final bool granted = await _ensureUsages(const <PermissionUsage>[
        PermissionUsage.mediaLibrary,
      ]);
      if (!granted) return;
    }

    try {
      final XFile? file = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1920,
      );
      if (file == null) return;
      await sendImageMessage(file);
    } catch (e, s) {
      appLogger.logger.e(
        '选择图片失败: $e',
        error: e,
        stackTrace: s,
      );
      _feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 解析图片尺寸后，立即插入本地数据库并后台上传发送。
  Future<void> sendImageMessage(XFile file) async {
    try {
      // 1. 读取图片信息
      final Uint8List bytes = await file.readAsBytes();
      final ui.Image decoded = await decodeImageFromList(bytes);

      // 2. 复制图片到应用文档目录
      final String localPath = await _copyImageToDocuments(file, bytes);

      // 3. 立即插入本地数据库（UI 立即显示本地图片）
      final LocalMessage pending = await _imFacade.insertLocalImageMessage(
        contactId: _contactKey,
        peerUid: _peerUid,
        localPath: localPath,
        width: decoded.width,
        height: decoded.height,
        peerName: _pickNonEmpty(_state.peerUser.value?.nick) ?? _args.peerName,
        peerAvatar:
            _pickNonEmpty(_state.peerUser.value?.portrait) ?? _args.peerAvatar,
        isOfficial: _state.peerConversationInfo.value?.isOfficial ?? false,
      );

      // 4. 后台执行上传和发送（不阻塞 UI）
      _uploadAndSendImage(pending, bytes);
      _scrollToBottom();
    } catch (e, s) {
      appLogger.logger.e(
        '发送图片失败: $e',
        error: e,
        stackTrace: s,
      );
      _feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 重试发送失败的图片消息。
  Future<void> retryImageMessage(LocalMessage message) async {
    final String? localPath = message.attachmentLocalPath;
    final String? existingUrl =
        message.rawPayload['image_content']?['url'] as String?;

    // 先将状态改为 pending
    await _imFacade.updateMessageStatus(message.rowId, MessageStatus.pending);

    try {
      if (existingUrl != null && existingUrl.isNotEmpty) {
        // URL 已有，直接重新发送
        await _imFacade.sendExistingImageMessage(
          rowId: message.rowId,
          contactId: _contactKey,
          remoteContactId: _getContactId(),
          peerUid: _peerUid,
          isOfficial: _state.peerConversationInfo.value?.isOfficial ?? false,
          from: _args.from,
          peerName:
              _pickNonEmpty(_state.peerUser.value?.nick) ?? _args.peerName,
          peerAvatar:
              _pickNonEmpty(_state.peerUser.value?.portrait) ?? _args.peerAvatar,
        );
        UserService.to.refreshWalletInfo();
      } else if (localPath != null && File(localPath).existsSync()) {
        // 需要重新上传
        final Uint8List bytes = await File(localPath).readAsBytes();
        await _uploadAndSendImage(message, bytes);
      } else {
        // 本地文件已丢失，无法重试
        await _imFacade.updateMessageStatus(
          message.rowId,
          MessageStatus.failed,
        );
        _feedback.showToast(TranslationKeys.requestFailed.tr);
      }
    } catch (e, s) {
      appLogger.logger.e(
        '重试发送图片失败: $e',
        error: e,
        stackTrace: s,
      );
      // 失败状态已在 repository 中更新
    }
  }

  /// 复制图片到应用文档目录，确保文件持久化。
  Future<String> _copyImageToDocuments(XFile file, Uint8List bytes) async {
    final Directory dir = await getApplicationDocumentsDirectory();
    final Directory chatImagesDir = Directory('${dir.path}/chat_images');
    if (!chatImagesDir.existsSync()) {
      chatImagesDir.createSync(recursive: true);
    }

    final String fileName =
        '${DateTime.now().millisecondsSinceEpoch}_${path.basename(file.path)}';
    final String targetPath = '${chatImagesDir.path}/$fileName';
    await File(targetPath).writeAsBytes(bytes);

    return targetPath;
  }

  /// 后台上传图片并发送消息。
  Future<void> _uploadAndSendImage(
      LocalMessage pending, Uint8List bytes) async {
    try {
      // 上传图片
      final String url =
          await _uploadImageBytes(bytes, pending.attachmentLocalPath!);

      // 更新远程 URL
      await _imFacade.updateImageMessageUrl(pending.rowId, url);

      // 发送消息
      await _imFacade.sendExistingImageMessage(
        rowId: pending.rowId,
        contactId: _contactKey,
        remoteContactId: _getContactId(),
        peerUid: _peerUid,
        isOfficial: _state.peerConversationInfo.value?.isOfficial ?? false,
        from: _args.from,
        peerName: _pickNonEmpty(_state.peerUser.value?.nick) ?? _args.peerName,
        peerAvatar:
            _pickNonEmpty(_state.peerUser.value?.portrait) ?? _args.peerAvatar,
      );
      UserService.to.refreshWalletInfo();
    } catch (e, s) {
      appLogger.logger.e(
        '上传发送图片失败: $e',
        error: e,
        stackTrace: s,
      );
      try {
        await _imFacade.updateMessageStatus(
          pending.rowId,
          MessageStatus.failed,
        );
      } catch (_) {
        // 忽略状态更新失败，避免掩盖原始错误
      }
      // 根据接口错误信息提示用户
      if (e is AppException) {
        _feedback.showToast(e.message);
        // 错误码 20000：余额不足，弹出金币商店
        if (e.statusCode == 20000) {
          CoinStoreBottomSheet.show(from: RechargeFrom.messageIm);
        }
      } else {
        _feedback.showToast(TranslationKeys.requestFailed.tr);
      }
    }
  }

  /// 上传图片字节数据，返回远程 URL。
  Future<String> _uploadImageBytes(Uint8List bytes, String localPath) async {
    final String fileName = localPath.split(RegExp(r'[\\/]')).last;
    final UploadImageResponseData? response =
        await upload_req.UploadRequest.uploadImage(
            bytes: bytes, fileName: fileName);

    if (response == null) {
      throw ServerException(message: TranslationKeys.requestFailed.tr);
    }

    final String? url = upload_req.UploadRequest.resolveUrl(response);
    if (url == null || url.isEmpty) {
      throw ServerException(message: TranslationKeys.requestFailed.tr);
    }
    return url;
  }

  /// 辅助方法：返回 trim 后非空的字符串，否则返回 null
  String? _pickNonEmpty(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return trimmed;
  }

  /// 释放资源（如有需要）
  void dispose() {
    // ImagePicker 不需要显式释放
  }
}
