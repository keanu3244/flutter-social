import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../../../core/http/request/im.dart' as req;
import '../../../core/logger/app_logger.dart';
import '../../../data/models/im_local_models.dart';
import '../../../data/models/im_models.dart' as im;
import '../../../data/models/user_models.dart' as um;
import '../../../data/repository/user_profile_repository.dart';
import '../../../services/im_facade.dart';
import '../../../services/im_service.dart';
import '../chat_state.dart';

/// 聊天对端信息控制器
///
/// 负责加载和管理对端用户的资料、相册、会话信息和快捷语。
/// 从 ChatLogic 中拆分出来，降低单个类的职责。
class ChatPeerInfoController {
  ChatPeerInfoController({
    required ImFacade imFacade,
    required ImService imService,
    required UserProfileRepository profileRepository,
    required ChatState state,
    required String contactKey,
    required int peerUid,
    required int? Function() getSelfUid,
    required num? Function() getContactId,
    required void Function(num?) updateContactId,
  })  : _imFacade = imFacade,
        _imService = imService,
        _profileRepository = profileRepository,
        _state = state,
        _contactKey = contactKey,
        _peerUid = peerUid,
        _getSelfUid = getSelfUid,
        _getContactId = getContactId,
        _updateContactId = updateContactId;

  final ImFacade _imFacade;
  final ImService _imService;
  final UserProfileRepository _profileRepository;
  final ChatState _state;
  final String _contactKey;
  final int _peerUid;
  final int? Function() _getSelfUid;
  final num? Function() _getContactId;
  final void Function(num?) _updateContactId;

  bool _quickMessagesRequested = false;
  bool _peerProfileRequested = false;
  bool _peerAlbumRequested = false;

  CancelToken? _peerProfileCancelToken;
  CancelToken? _peerAlbumCancelToken;

  /// 页面展示后清零会话未读数，不阻塞主流程。
  Future<void> clearConversationUnread() async {
    final num? contactId = _getContactId();
    if ((contactId ?? 0) > 0) {
      try {
        await _imService.clearConversationUnread(contactId!);
      } catch (e, s) {
        appLogger.logger.w(
          '清空未读失败: $e',
          error: e,
          stackTrace: s,
        );
      }
    } else {
      _imFacade.markConversationRead(_contactKey);
    }
  }

  /// 查询关系对话信息
  Future<void> loadConversationInfoIfNeeded() async {
    final int? selfUid = _getSelfUid();
    if (selfUid == null) return;

    try {
      final req.PeerConversationInfo response =
          await req.ImRequest.fetchPeerConversationInfo(
        uid: selfUid,
        peerId: _peerUid,
      );
      _state.peerConversationInfo.value = response;
      _updateContactId(response.contactId);
      _maybeLoadQuickMessages();
    } catch (e, s) {
      appLogger.logger.w(
        '查询会话信息失败: $e',
        error: e,
        stackTrace: s,
      );
    }
  }

  /// 加载对端用户资料
  Future<void> loadPeerProfile() async {
    if (_peerProfileRequested) return;
    if (_peerUid <= 0) return;
    _peerProfileRequested = true;
    _state.peerInfoLoading.value = true;

    // 本地优先：若有缓存，先回显
    try {
      final um.UserInfo? cached = await _profileRepository.readCachedUser(
        _peerUid,
      );
      if (cached != null) {
        _state.peerUser.value = cached;
        _state.peerInfoLoading.value = false;
      }
    } catch (e, s) {
      appLogger.logger.w(
        '读取对端资料缓存失败: $e',
        error: e,
        stackTrace: s,
      );
    }

    // 并行刷新最新数据
    _peerProfileCancelToken?.cancel('restart');
    _peerProfileCancelToken = CancelToken();
    try {
      final um.UserInfo info = await _profileRepository.fetchRemoteUser(
        _peerUid,
        cancelToken: _peerProfileCancelToken,
      );
      _state.peerUser.value = info;

      // 同步会话内对端摘要（昵称/头像/官方标记）
      final LocalConversation? existing = _findLocalConversation();
      final int peerUid = info.uid.toInt();
      final String? nextName = _pickNonEmpty(info.nick);
      final String? nextAvatar = _pickNonEmpty(info.portrait);
      final bool? nextOfficial =
          existing == null || existing.isOfficial != info.isOfficial
              ? info.isOfficial
              : null;
      final bool nameChanged =
          nextName != null &&
          (existing == null || existing.peerName != nextName);
      final bool avatarChanged =
          nextAvatar != null &&
          (existing == null || existing.peerAvatar != nextAvatar);
      final bool shouldUpdate =
          (existing == null || existing.peerUid != peerUid) ||
          nameChanged ||
          avatarChanged ||
          nextOfficial != null;

      if (shouldUpdate) {
        await _imFacade.updatePeerProfile(
          contactId: _contactKey,
          peerUid: peerUid,
          peerName: nextName,
          peerAvatar: nextAvatar,
          isOfficial: nextOfficial,
        );
      }

      final req.PeerConversationInfo? currentInfo =
          _state.peerConversationInfo.value;
      if (currentInfo != null &&
          (currentInfo.isOfficial ?? false) != info.isOfficial) {
        _state.peerConversationInfo.value = req.PeerConversationInfo(
          contactId: currentInfo.contactId,
          lastReadMsgId: currentInfo.lastReadMsgId,
          isOfficial: info.isOfficial,
        );
      }
    } on DioException catch (e) {
      if (e.type != DioExceptionType.cancel) {
        appLogger.logger.w(
          '刷新聊天对象资料失败: ${e.message}',
          error: e,
          stackTrace: e.stackTrace,
        );
      }
    } catch (e, s) {
      appLogger.logger.w(
        '刷新聊天对象资料失败: $e',
        error: e,
        stackTrace: s,
      );
    } finally {
      _state.peerInfoLoading.value = false;
    }
  }

  /// 加载对端相册
  Future<void> loadPeerAlbums() async {
    if (_peerAlbumRequested) return;
    if (_peerUid <= 0) return;
    _peerAlbumRequested = true;
    _state.albumLoading.value = true;
    try {
      // 本地优先
      try {
        final cached = await _profileRepository.readCachedAlbums(_peerUid);
        final List<um.UserAlbum> approved =
            cached.where((a) => a.state == 1).toList();
        if (approved.isNotEmpty) {
          _state.peerAlbums.assignAll(approved.take(6));
          _state.albumLoading.value = false;
        }
      } catch (e, s) {
        appLogger.logger.w(
          '读取相册缓存失败: $e',
          error: e,
          stackTrace: s,
        );
      }

      // 并行刷新
      _peerAlbumCancelToken?.cancel('restart');
      _peerAlbumCancelToken = CancelToken();
      final latest = await _profileRepository.fetchRemoteAlbums(
        _peerUid,
        cancelToken: _peerAlbumCancelToken,
      );
      final List<um.UserAlbum> approved =
          latest.where((um.UserAlbum album) => album.state == 1).toList();
      _state.peerAlbums.assignAll(approved.take(6));
    } catch (e, s) {
      appLogger.logger.w(
        '加载相册失败: $e',
        error: e,
        stackTrace: s,
      );
    } finally {
      _state.albumLoading.value = false;
    }
  }

  /// 同步服务器返回的会话 ID 到 peerConversationInfo
  void syncPeerConversationContactId(num? value) {
    if (value == null) return;
    final req.PeerConversationInfo? info = _state.peerConversationInfo.value;
    if (info == null) return;
    final int resolved = value.toInt();
    if ((info.contactId ?? 0) == resolved) {
      return;
    }
    _state.peerConversationInfo.value = req.PeerConversationInfo(
      contactId: resolved,
      lastReadMsgId: info.lastReadMsgId,
      isOfficial: info.isOfficial,
    );
  }

  void _maybeLoadQuickMessages() {
    final info = _state.peerConversationInfo.value;
    if (info?.isOfficial == true) {
      _state.quickMessages.clear();
      return;
    }
    if (_quickMessagesRequested) return;
    _quickMessagesRequested = true;
    _loadQuickMessages();
  }

  Future<void> _loadQuickMessages() async {
    if (_state.quickMessages.isNotEmpty) return;
    _state.quickMessagesLoading.value = true;
    try {
      final im.GetQuickMessageResponseData response =
          await req.ImRequest.getQuickMessage(
        peerUid: _peerUid,
        pageType: req.QuickMessagePageType.im,
      );
      final List<String> messages = _resolveQuickMessages(response);
      _state.quickMessages.assignAll(messages);
    } catch (e, s) {
      appLogger.logger.w(
        '加载快捷语失败: $e',
        error: e,
        stackTrace: s,
      );
    } finally {
      _state.quickMessagesLoading.value = false;
    }
  }

  List<String> _resolveQuickMessages(im.GetQuickMessageResponseData data) {
    return data.showLang;
  }

  LocalConversation? _findLocalConversation() {
    for (final LocalConversation item in _imFacade.conversations) {
      if (item.contactId == _contactKey) {
        return item;
      }
    }
    return null;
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
    _peerProfileCancelToken?.cancel('dispose');
    _peerAlbumCancelToken?.cancel('dispose');
  }
}
