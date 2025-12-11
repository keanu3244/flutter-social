import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:flutter_sound/flutter_sound.dart' hide PlayerState, AudioSource;
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import '../../../core/error/app_exceptions.dart';
import '../../../core/http/request/upload.dart' as upload_req;
import '../../../core/logger/app_logger.dart';
import '../../../core/permissions/permission_manager.dart';
import '../../../core/utils/toast_util.dart';
import '../../../constants/recharge_from.dart';
import '../../../data/models/im_local_models.dart';
import '../../../data/models/im_models.dart' as im;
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
import '../chat_voice_recorder_controller.dart';
import '../widgets/chat_recording_dialog.dart';

/// 聊天语音消息控制器
///
/// 负责语音录制、上传、发送、播放和重试等操作。
/// 从 ChatLogic 中拆分出来，降低单个类的职责。
class ChatAudioMessageController {
  ChatAudioMessageController({
    required ImFacade imFacade,
    required ChatFeedbackService feedback,
    required ChatState state,
    required ChatArguments args,
    required String contactKey,
    required int peerUid,
    required num? Function() getContactId,
    required Future<bool> Function(List<PermissionUsage>) ensureUsages,
    required void Function() scrollToBottom,
    required String Function(im.ContactsMessageData) messageKeyBuilder,
    ChatVoiceRecorder? voiceRecorder,
    AudioPlayer? audioPlayer,
  })  : _imFacade = imFacade,
        _feedback = feedback,
        _state = state,
        _args = args,
        _contactKey = contactKey,
        _peerUid = peerUid,
        _getContactId = getContactId,
        _ensureUsages = ensureUsages,
        _scrollToBottom = scrollToBottom,
        _messageKeyBuilder = messageKeyBuilder,
        _voiceRecorder = voiceRecorder ?? VoiceRecorderController(FlutterSoundRecorder()),
        _audioPlayer = audioPlayer ?? AudioPlayer();

  final ImFacade _imFacade;
  final ChatFeedbackService _feedback;
  final ChatState _state;
  final ChatArguments _args;
  final String _contactKey;
  final int _peerUid;
  final num? Function() _getContactId;
  final Future<bool> Function(List<PermissionUsage>) _ensureUsages;
  final void Function() _scrollToBottom;
  final String Function(im.ContactsMessageData) _messageKeyBuilder;
  final ChatVoiceRecorder _voiceRecorder;
  final AudioPlayer _audioPlayer;

  static const String _recordingDialogTag = 'chat-recording-dialog';
  bool _recordingDialogVisible = false;
  Worker? _recordingStateWorker;

  /// 初始化控制器，监听录音状态和播放器状态
  void init() {
    _recordingStateWorker = ever<bool>(
      _state.recording,
      _handleRecordingStatusChanged,
    );
    _listenAudioPlayer();

    // 设置最大录制时长回调
    _voiceRecorder.onMaxDurationReached = _handleMaxDurationReached;
  }

  /// 处理达到最大录制时长
  void _handleMaxDurationReached() {
    if (_state.recording.value) {
      stopRecording();
    }
  }

  /// 检查是否处于通话中，如果是则显示提示并返回 true
  bool _checkCallBusy() {
    if (CallService.to.state != CallState.idle) {
      ToastUtil.showImmediate(TranslationKeys.callBusyNoOperation.tr);
      return true;
    }
    return false;
  }

  /// 启动语音录制
  Future<void> startRecording() async {
    // 通话中禁止录音
    if (_checkCallBusy()) return;
    final bool granted = await _ensureUsages(const <PermissionUsage>[
      PermissionUsage.microphone,
    ]);
    if (!granted) return;

    final bool ready = await _voiceRecorder.ensureReady();
    if (!ready) {
      _feedback.showToast(TranslationKeys.requestFailed.tr);
      return;
    }

    try {
      final Directory dir = await getTemporaryDirectory();
      final String fileName =
          'chat_${_getContactId() ?? _peerUid}_${DateTime.now().millisecondsSinceEpoch}.aac';
      final String filePath = '${dir.path}${Platform.pathSeparator}$fileName';
      await _voiceRecorder.start(
        filePath: filePath,
        callbacks: VoiceRecorderCallbacks(
          onStart: () {
            _state.recording.value = true;
            _state.recordingDurationMs.value = 0;
            updateRecordingCancelHint(false);
          },
          onProgress: (Duration elapsed) {
            _state.recordingDurationMs.value = elapsed.inMilliseconds;
          },
          onCancel: () {
            _state.recording.value = false;
            _state.recordingDurationMs.value = 0;
            updateRecordingCancelHint(false);
          },
          onComplete: (_) {
            _state.recording.value = false;
            updateRecordingCancelHint(false);
          },
          onError: (_) {
            _state.recording.value = false;
            _state.recordingDurationMs.value = 0;
            updateRecordingCancelHint(false);
          },
        ),
      );
    } catch (e, s) {
      appLogger.logger.e(
        '开始录音失败: $e',
        error: e,
        stackTrace: s,
      );
      _feedback.showToast(TranslationKeys.requestFailed.tr);
      _state.recording.value = false;
    }
  }

  /// 停止录制，依据时长决定是否发送或提示过短
  Future<void> stopRecording({bool discard = false}) async {
    if (!_state.recording.value && !discard) {
      return;
    }
    final VoiceRecordingResult? result = await _voiceRecorder.stop(
      discard: discard,
    );

    if (result == null) {
      return;
    }

    _state.recordingDurationMs.value = 0;

    if (result.duration.inMilliseconds < 600) {
      try {
        File(result.path).deleteSync();
      } catch (e) {
        appLogger.logger.w('删除短录音失败: $e');
      }
      _feedback.showToast(TranslationKeys.chatRecordTooShort.tr);
      return;
    }

    try {
      // 1. 复制到持久化目录
      final String localPath = await _copyAudioToDocuments(result.path);

      // 2. 读取文件字节
      final Uint8List bytes = await File(localPath).readAsBytes();

      // 3. 计算时长（四舍五入，最小 1 秒，最大 60 秒）
      final int durationSeconds = (result.duration.inMilliseconds / 1000)
          .round()
          .clamp(1, 60);

      // 4. 插入本地消息（pending 状态，UI 立即显示）
      final LocalMessage pending = await _imFacade.insertLocalAudioMessage(
        contactId: _contactKey,
        peerUid: _peerUid,
        localPath: localPath,
        durationSeconds: durationSeconds,
        peerName: _pickNonEmpty(_state.peerUser.value?.nick) ?? _args.peerName,
        peerAvatar:
            _pickNonEmpty(_state.peerUser.value?.portrait) ?? _args.peerAvatar,
        isOfficial: _state.peerConversationInfo.value?.isOfficial ?? false,
      );

      // 5. 后台上传发送（不阻塞 UI）
      _uploadAndSendAudio(pending, bytes);
      _scrollToBottom();
    } catch (e, s) {
      appLogger.logger.e(
        '发送语音失败: $e',
        error: e,
        stackTrace: s,
      );
      _feedback.showToast(TranslationKeys.requestFailed.tr);
    }
  }

  /// 更新录音取消提示状态
  void updateRecordingCancelHint(bool value) {
    _state.recordingCancelHint.value = value;
  }

  /// 提前初始化录音器，降低首次启动的延迟
  void prewarmRecorder() {
    _voiceRecorder.ensureReady();
  }

  /// 控制语音消息播放，支持点击同一条时暂停
  ///
  /// [localPath] 本地文件路径，优先使用（避免远程 URL 过期导致 404）
  Future<void> playVoice(im.ContactsMessageData message, {String? localPath}) async {
    // 通话中禁止播放语音
    if (_checkCallBusy()) return;

    final String key = _messageKeyBuilder(message);
    final String? currentKey = _state.playingMessageKey.value;
    if (currentKey != null && currentKey == key) {
      await _audioPlayer.stop();
      _state.playingMessageId.value = null;
      _state.playingMessageKey.value = null;
      _state.playingMessageUrl.value = null;
      return;
    }

    // 优先使用本地路径（自己录制的语音本地文件更可靠，远程 URL 可能过期）
    final String? remoteUrl = message.content?.audioContent?.url;
    final String? url = (localPath != null && localPath.isNotEmpty)
        ? localPath
        : remoteUrl;

    if (url == null || url.isEmpty) {
      _feedback.showToast(TranslationKeys.chatAudioUnavailable.tr);
      return;
    }

    try {
      await _audioPlayer.stop();
      _state.playingMessageKey.value = key;
      _state.playingMessageId.value = message.msgId;
      _state.playingMessageUrl.value = url;
      final AudioSource source = url.startsWith('http')
          ? AudioSource.uri(Uri.parse(url))
          : AudioSource.file(url);
      await _audioPlayer.setAudioSource(source, preload: true);
      await _audioPlayer.play();
    } catch (e, s) {
      appLogger.logger.e(
        '播放语音失败: $e',
        error: e,
        stackTrace: s,
      );
      _feedback.showToast(TranslationKeys.requestFailed.tr);
      _state.playingMessageId.value = null;
      _state.playingMessageKey.value = null;
      _state.playingMessageUrl.value = null;
    }
  }

  /// 重试发送失败的语音消息
  Future<void> retryAudioMessage(LocalMessage message) async {
    final String? localPath = message.attachmentLocalPath;
    final String? existingUrl =
        message.rawPayload['audio_content']?['url'] as String?;

    // 先将状态改为 pending
    await _imFacade.updateMessageStatus(message.rowId, MessageStatus.pending);

    try {
      if (existingUrl != null && existingUrl.isNotEmpty) {
        // URL 已有，直接重新发送
        await _imFacade.sendExistingAudioMessage(
          rowId: message.rowId,
          contactId: _contactKey,
          remoteContactId: _getContactId(),
          peerUid: _peerUid,
          isOfficial: _state.peerConversationInfo.value?.isOfficial ?? false,
          from: _args.from,
          peerName:
              _pickNonEmpty(_state.peerUser.value?.nick) ?? _args.peerName,
          peerAvatar: _pickNonEmpty(_state.peerUser.value?.portrait) ??
              _args.peerAvatar,
        );
        UserService.to.refreshWalletInfo();
      } else if (localPath != null && File(localPath).existsSync()) {
        // 需要重新上传
        final Uint8List bytes = await File(localPath).readAsBytes();
        await _uploadAndSendAudio(message, bytes);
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
        '重试发送语音失败: $e',
        error: e,
        stackTrace: s,
      );
      // 失败状态已在 repository 中更新
    }
  }

  /// 处理录音状态变化
  void _handleRecordingStatusChanged(bool isRecording) {
    if (isRecording) {
      updateRecordingCancelHint(false);
      _showRecordingDialog();
      return;
    }
    updateRecordingCancelHint(false);
    _hideRecordingDialog();
  }

  /// 显示录音对话框
  void _showRecordingDialog() {
    if (_recordingDialogVisible) return;
    SmartDialog.show(
      tag: _recordingDialogTag,
      alignment: Alignment.center,
      usePenetrate: true,
      useAnimation: false,
      maskColor: Colors.transparent,
      clickMaskDismiss: false,
      backType: SmartBackType.block,
      keepSingle: true,
      builder: (_) => ChatRecordingDialog(state: _state),
    );
    _recordingDialogVisible = true;
  }

  /// 隐藏录音对话框
  void _hideRecordingDialog() {
    if (!_recordingDialogVisible) return;
    SmartDialog.dismiss(tag: _recordingDialogTag);
    _recordingDialogVisible = false;
  }

  /// 复制音频到应用文档目录，确保文件持久化
  Future<String> _copyAudioToDocuments(String sourcePath) async {
    final Directory dir = await getApplicationDocumentsDirectory();
    final Directory chatAudiosDir = Directory('${dir.path}/chat_audios');
    if (!chatAudiosDir.existsSync()) {
      chatAudiosDir.createSync(recursive: true);
    }

    final String fileName =
        '${DateTime.now().millisecondsSinceEpoch}_${path.basename(sourcePath)}';
    final String targetPath = '${chatAudiosDir.path}/$fileName';
    await File(sourcePath).copy(targetPath);

    // 删除临时文件
    try {
      await File(sourcePath).delete();
    } catch (_) {}

    return targetPath;
  }

  /// 后台上传音频并发送消息
  Future<void> _uploadAndSendAudio(
      LocalMessage pending, Uint8List bytes) async {
    try {
      // 上传音频
      final String fileName = path.basename(pending.attachmentLocalPath!);
      final UploadImageResponseData response =
          await upload_req.UploadRequest.uploadMedia(
        bytes: bytes,
        fileName: fileName.isEmpty ? 'audio.aac' : fileName,
        mimeType: 'audio/aac',
      );
      final String? url = upload_req.UploadRequest.resolveUrl(response);
      if (url == null || url.isEmpty) {
        throw ServerException(message: TranslationKeys.requestFailed.tr);
      }

      // 更新远程 URL
      await _imFacade.updateAudioMessageUrl(pending.rowId, url);

      // 发送消息
      await _imFacade.sendExistingAudioMessage(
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
        '上传发送语音失败: $e',
        error: e,
        stackTrace: s,
      );
      try {
        await _imFacade.updateMessageStatus(
          pending.rowId,
          MessageStatus.failed,
        );
      } catch (_) {}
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

  /// 监听音频播放器状态，播放结束后复位 UI
  void _listenAudioPlayer() {
    _audioPlayer.playerStateStream.listen((PlayerState state) {
      if (state.processingState == ProcessingState.completed ||
          state.processingState == ProcessingState.idle) {
        _state.playingMessageId.value = null;
        _state.playingMessageKey.value = null;
        _state.playingMessageUrl.value = null;
      }
    });
  }

  /// 辅助方法：返回 trim 后非空的字符串，否则返回 null
  String? _pickNonEmpty(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return trimmed;
  }

  /// 释放资源
  void dispose() {
    _hideRecordingDialog();
    _recordingStateWorker?.dispose();
    _voiceRecorder.dispose();
    _audioPlayer.dispose();
  }
}
