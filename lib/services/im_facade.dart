import 'dart:async';

import 'package:get/get.dart';

import '../core/http/request/im.dart' as req;
import '../core/logger/app_logger.dart';
import '../data/models/im_local_models.dart';
import '../data/models/im_models.dart' as remote;
import '../data/models/user_models.dart' show AppI18nShowLangExtension;
import '../data/repository/im_repository.dart';
import '../i18n/index.dart';
import 'event_bus_service.dart';
import 'events/im_events.dart';
import 'events/gift_notify_event.dart';
import 'events/message_notify_event.dart';
import 'user_service.dart';

/// IM Facade：对外暴露统一的 IM 能力入口，隐藏本地缓存与远端同步细节。
class ImFacade extends GetxService {
  ImFacade({required ImRepository repository}) : _repository = repository;

  static ImFacade get to => Get.find<ImFacade>();

  final ImRepository _repository;
  final EventBusService _eventBus = EventBusService.to;
  final UserService _userService = UserService.to;

  final RxList<LocalConversation> conversations = <LocalConversation>[].obs;
  final RxInt totalUnread = 0.obs;

  StreamSubscription<List<LocalConversation>>? _conversationSub;
  StreamSubscription<ImPeerMessageEvent>? _peerMessageSub;
  Future<void> _peerMessageQueue = Future<void>.value();

  @override
  void onInit() {
    super.onInit();
    _conversationSub = _repository.watchConversations().listen((list) {
      conversations.assignAll(list);
      totalUnread.value = list.fold<int>(
        0,
        (sum, item) => sum + item.unreadCount,
      );
    });
    _peerMessageSub = _eventBus.on<ImPeerMessageEvent>().listen(
      _enqueuePeerEvent,
    );
  }

  @override
  void onClose() {
    _conversationSub?.cancel();
    _peerMessageSub?.cancel();
    super.onClose();
  }

  Stream<List<LocalConversation>> watchConversations() {
    return _repository.watchConversations();
  }

  Stream<List<LocalMessage>> watchMessages(String contactId) {
    return _repository.watchMessages(contactId);
  }

  Stream<List<LocalMessage>> watchRecentMessages(
    String contactId, {
    int limit = 200,
  }) {
    return _repository.watchRecentMessages(contactId, limit: limit);
  }

  Future<List<LocalMessage>> loadHistory(
    String contactId, {
    int limit = 30,
    int? beforeRowId,
  }) {
    return _repository.fetchMessages(
      contactId,
      limit: limit,
      beforeRowId: beforeRowId,
    );
  }

  Future<List<LocalMessage>> loadByRemoteIds(
    String contactId,
    List<int> msgIds,
  ) {
    return _repository.fetchMessagesByRemoteIds(contactId, msgIds);
  }

  Future<LocalMessage> sendTextMessage({
    required String contactId,
    num? remoteContactId,
    required int peerUid,
    required String text,
    bool isOfficial = false,
    remote.ContactsMessageType messageType = remote.ContactsMessageType.text,
    String? peerName,
    String? peerAvatar,
  }) {
    final Map<String, dynamic> payload = <String, dynamic>{
      'text_content': <String, dynamic>{'content': text},
    };
    return sendMessage(
      contactId: contactId,
      remoteContactId: remoteContactId,
      peerUid: peerUid,
      msgType: messageType,
      payload: payload,
      isOfficial: isOfficial,
      peerName: peerName,
      peerAvatar: peerAvatar,
    );
  }

  Future<LocalMessage> sendMessage({
    required String contactId,
    num? remoteContactId,
    required int peerUid,
    required remote.ContactsMessageType msgType,
    required Map<String, dynamic> payload,
    bool isOfficial = false,
    remote.IMSendMessageFrom from = remote.IMSendMessageFrom.imChatList,
    String? roomId,
    String? peerName,
    String? peerAvatar,
  }) async {
    try {
      return await _repository.sendPeerMessage(
        contactId: contactId,
        remoteContactId: remoteContactId,
        peerUid: peerUid,
        msgType: msgType,
        payload: payload,
        isOfficial: isOfficial,
        from: from,
        roomId: roomId,
        peerName: peerName,
        peerAvatar: peerAvatar,
      );
    } catch (error, stack) {
      appLogger.logger.e(
        '发送消息失败: $error',
        error: error,
        stackTrace: stack,
      );
      rethrow;
    }
  }

  Future<void> cacheRemoteMessages({
    required String contactId,
    required List<remote.ContactsMessageData> messages,
  }) {
    return _repository.cacheRemoteMessages(contactId, messages);
  }

  Future<void> cacheRemoteConversations(
    List<remote.ContactsData> conversations,
  ) {
    return _repository.cacheRemoteConversations(conversations);
  }

  Future<void> markConversationRead(String contactId) {
    return _repository.markConversationRead(contactId);
  }

  Future<void> updatePeerProfile({
    required String contactId,
    int? peerUid,
    String? peerName,
    String? peerAvatar,
    bool? isOfficial,
  }) {
    return _repository.updateConversationPeerProfile(
      contactId,
      peerUid: peerUid,
      peerName: peerName,
      peerAvatar: peerAvatar,
      isOfficial: isOfficial,
    );
  }

  Future<void> deleteConversation(String contactId) {
    return _repository.deleteConversationCascade(contactId);
  }

  Future<void> clearLocalMessages(String contactId) {
    return _repository.clearConversationMessages(contactId);
  }

  Future<LocalMessage?> saveMessageTranslation({
    required int rowId,
    required String languageCode,
    required String translation,
  }) {
    return _repository.saveMessageTranslation(
      rowId: rowId,
      languageCode: languageCode,
      translation: translation,
    );
  }

  Future<List<LocalMessage>> saveMessageTranslationsBatch(
    List<({int rowId, String languageCode, String translation})> items,
  ) {
    return _repository.saveMessageTranslationsBatch(items);
  }

  /// 插入本地图片消息（仅本地路径，无远程 URL），用于优化图片发送体验。
  Future<LocalMessage> insertLocalImageMessage({
    required String contactId,
    required int peerUid,
    required String localPath,
    required int width,
    required int height,
    String? peerName,
    String? peerAvatar,
    bool isOfficial = false,
  }) {
    return _repository.insertLocalImageMessage(
      contactId: contactId,
      peerUid: peerUid,
      localPath: localPath,
      width: width,
      height: height,
      peerName: peerName,
      peerAvatar: peerAvatar,
      isOfficial: isOfficial,
    );
  }

  /// 上传成功后更新消息的远程 URL。
  Future<void> updateImageMessageUrl(int rowId, String remoteUrl) {
    return _repository.updateImageMessageUrl(rowId, remoteUrl);
  }

  /// 发送已存在的本地图片消息（上传完成后调用，或重试时调用）。
  Future<LocalMessage> sendExistingImageMessage({
    required int rowId,
    required String contactId,
    num? remoteContactId,
    required int peerUid,
    bool isOfficial = false,
    remote.IMSendMessageFrom from = remote.IMSendMessageFrom.imChatList,
    String? roomId,
    String? peerName,
    String? peerAvatar,
  }) {
    return _repository.sendExistingImageMessage(
      rowId: rowId,
      contactId: contactId,
      remoteContactId: remoteContactId,
      peerUid: peerUid,
      isOfficial: isOfficial,
      from: from,
      roomId: roomId,
      peerName: peerName,
      peerAvatar: peerAvatar,
    );
  }

  /// 更新消息状态。
  Future<void> updateMessageStatus(int rowId, MessageStatus status) {
    return _repository.updateMessageStatus(rowId, status);
  }

  /// 根据 rowId 获取本地消息。
  Future<LocalMessage?> getMessageByRowId(int rowId) {
    return _repository.getMessageByRowId(rowId);
  }

  /// 插入本地语音消息（仅本地路径，无远程 URL），用于优化语音发送体验。
  Future<LocalMessage> insertLocalAudioMessage({
    required String contactId,
    required int peerUid,
    required String localPath,
    required int durationSeconds,
    String? peerName,
    String? peerAvatar,
    bool isOfficial = false,
  }) {
    return _repository.insertLocalAudioMessage(
      contactId: contactId,
      peerUid: peerUid,
      localPath: localPath,
      durationSeconds: durationSeconds,
      peerName: peerName,
      peerAvatar: peerAvatar,
      isOfficial: isOfficial,
    );
  }

  /// 上传成功后更新语音消息的远程 URL。
  Future<void> updateAudioMessageUrl(int rowId, String remoteUrl) {
    return _repository.updateAudioMessageUrl(rowId, remoteUrl);
  }

  /// 发送已存在的本地语音消息（上传完成后调用，或重试时调用）。
  Future<LocalMessage> sendExistingAudioMessage({
    required int rowId,
    required String contactId,
    num? remoteContactId,
    required int peerUid,
    bool isOfficial = false,
    remote.IMSendMessageFrom from = remote.IMSendMessageFrom.imChatList,
    String? roomId,
    String? peerName,
    String? peerAvatar,
  }) {
    return _repository.sendExistingAudioMessage(
      rowId: rowId,
      contactId: contactId,
      remoteContactId: remoteContactId,
      peerUid: peerUid,
      isOfficial: isOfficial,
      from: from,
      roomId: roomId,
      peerName: peerName,
      peerAvatar: peerAvatar,
    );
  }

  Future<ConversationSyncResult> syncConversations({
    required int pageSize,
    required int versionId,
    req.Direction direction = req.Direction.forward,
    int? lastBusType,
  }) {
    return _repository.syncConversationsFromRemote(
      pageSize: pageSize,
      versionId: versionId,
      direction: direction,
      lastBusType: lastBusType,
    );
  }

  /// 长链推送即时消息事件处理：按会话分组写入数据库，并累加未读。
  Future<void> _handlePeerMessageEvent(ImPeerMessageEvent event) async {
    if (event.socketMessages.isEmpty) return;
    final int? selfUid = _userService.uid;
    final Map<String, List<remote.ContactsMessageData>> grouped =
        <String, List<remote.ContactsMessageData>>{};

    for (final remote.SocketImPeerMessageData socketMessage
        in event.socketMessages) {
      final remote.SocketImPeerLinkMsg? linkMsg = socketMessage.linkMsg;
      if (linkMsg == null || linkMsg.tp != remote.ImPeerLinkMsgType.msg) {
        continue;
      }
      final remote.ContactsMessageData? info = linkMsg.info;
      if (info == null) continue;
      final String? existingKey = _findContactKeyForMessage(info);
      final int? peerUid = _resolvePeerUid(info, selfUid);
      final String contactKey =
          existingKey ??
          ImRepository.contactKeyFor(
            peerUid: peerUid,
            remoteContactId: info.contactId,
          );
      if (contactKey == 'unknown') continue;
      grouped
          .putIfAbsent(contactKey, () => <remote.ContactsMessageData>[])
          .add(info);
    }

    for (final MapEntry<String, List<remote.ContactsMessageData>> entry
        in grouped.entries) {
      if (entry.value.isEmpty) continue;
      // 仅统计非本人消息，保持未读数与服务端语义一致。
      final int unreadIncrement = entry.value
          .where(
            (remote.ContactsMessageData msg) => !_isSelfMessage(msg, selfUid),
          )
          .length;
      try {
        await cacheRemoteMessages(contactId: entry.key, messages: entry.value);
        if (unreadIncrement > 0) {
          await _repository.increaseConversationUnread(
            entry.key,
            step: unreadIncrement,
          );
        }
        for (final remote.ContactsMessageData msg in entry.value) {
          if (_shouldNotifyGift(msg, selfUid)) {
            final remote.GiftMessageContentData? gift =
                msg.content?.giftContent;
            if (gift != null) {
              final GiftNotifyEvent notifyEvent = GiftNotifyEvent(
                msgId: msg.msgId,
                senderUid: msg.senderUid ?? gift.sender ?? 0,
                senderName: msg.sendUser?.nick ?? '',
                senderAvatar: msg.sendUser?.portrait,
                giftName: gift.giftNameI18N.showLang,
                giftImageUrl: gift.giftPic ?? '',
                giftCount: gift.num ?? 1,
                timestamp: DateTime.fromMillisecondsSinceEpoch(
                  msg.updateTimeMs ??
                      msg.createTimeMs ??
                      DateTime.now().millisecondsSinceEpoch,
                ),
                contactId: msg.contactId?.toInt(),
              );
              _eventBus.fire(notifyEvent);
            }
            continue;
          }

          final String preview = _buildMessagePreview(msg);
          if (preview.isEmpty) {
            continue;
          }
          if (_shouldNotifyMessage(msg, selfUid)) {
            final int senderUid =
                msg.senderUid ?? msg.sendUser?.uid ?? msg.peerUid ?? 0;
            final MessageNotifyEvent messageEvent = MessageNotifyEvent(
              msgId: msg.msgId,
              senderUid: senderUid,
              senderName: _resolveSenderName(msg, senderUid),
              senderAvatar: msg.sendUser?.portrait,
              messagePreview: preview,
              timestamp: DateTime.fromMillisecondsSinceEpoch(
                msg.updateTimeMs ??
                    msg.createTimeMs ??
                    DateTime.now().millisecondsSinceEpoch,
              ),
              contactId: msg.contactId?.toInt(),
            );
            _eventBus.fire(messageEvent);
          }
        }
      } catch (error, stack) {
        appLogger.logger.e(
          '同步长链即时消息失败: $error',
          error: error,
          stackTrace: stack,
        );
      }
    }
  }

  void _enqueuePeerEvent(ImPeerMessageEvent event) {
    _peerMessageQueue = _peerMessageQueue
        .catchError((_) {})
        .then((_) => _handlePeerMessageEvent(event));
  }

  int? _resolvePeerUid(remote.ContactsMessageData info, int? selfUid) {
    final int? peerUid = info.peerUid;
    if (peerUid != null && peerUid != 0) {
      if (selfUid != null && peerUid == selfUid) {
        // peerUid 指向自己，改用 sender/receiver 反推真实对端。
      } else {
        return peerUid;
      }
    }
    if (selfUid == null) {
      return info.senderUid ?? info.receiverUid;
    }
    return info.senderUid == selfUid ? info.receiverUid : info.senderUid;
  }

  /// 判断消息是否由自己发出，用于避免重复累加未读。
  bool _isSelfMessage(remote.ContactsMessageData msg, int? selfUid) {
    if (selfUid == null) return false;
    if (msg.senderUid != null) {
      return msg.senderUid == selfUid;
    }
    return msg.sendUser?.uid == selfUid;
  }

  bool _shouldNotifyGift(remote.ContactsMessageData msg, int? selfUid) {
    if (msg.msgType != remote.ContactsMessageType.gift) return false;
    return !_isSelfMessage(msg, selfUid);
  }

  bool _shouldNotifyMessage(remote.ContactsMessageData msg, int? selfUid) {
    if (_isSelfMessage(msg, selfUid)) {
      return false;
    }
    final remote.ContactsMessageType? type = msg.msgType;
    if (type == null) {
      return false;
    }
    if (type == remote.ContactsMessageType.gift ||
        type == remote.ContactsMessageType.tips) {
      return false;
    }
    return true;
  }

  String _buildMessagePreview(remote.ContactsMessageData msg) {
    final remote.ContactsMessageType? type = msg.msgType;
    if (type == null) {
      return '';
    }
    switch (type) {
      case remote.ContactsMessageType.text:
        return msg.content?.textContent?.content?.trim() ?? '';
      case remote.ContactsMessageType.image:
        return TranslationKeys.msgTypeImage.tr;
      case remote.ContactsMessageType.audio:
        return TranslationKeys.msgTypeAudio.tr;
      case remote.ContactsMessageType.card:
        final remote.CardMessageContentData? card = msg.content?.cardContent;
        if (card == null) {
          return TranslationKeys.msgTypeCard.tr;
        }
        final String? title = card.title?.trim();
        if (title != null && title.isNotEmpty) {
          return title;
        }
        final String? text = card.text?.trim();
        if (text != null && text.isNotEmpty) {
          return text;
        }
        return TranslationKeys.msgTypeCard.tr;
      case remote.ContactsMessageType.shareRoom:
        return TranslationKeys.msgTypeShareRoom.tr;
      case remote.ContactsMessageType.videoChat:
        return TranslationKeys.msgTypeVideoChat.tr;
      case remote.ContactsMessageType.video:
        return TranslationKeys.msgTypeVideo.tr;
      case remote.ContactsMessageType.privateVideo:
        return TranslationKeys.msgTypePrivateVideo.tr;
      case remote.ContactsMessageType.privateImage:
        return TranslationKeys.msgTypePrivateImage.tr;
      case remote.ContactsMessageType.gift:
        return '';
      case remote.ContactsMessageType.tips:
        return '';
    }
  }

  String _resolveSenderName(remote.ContactsMessageData msg, int senderUid) {
    final String? nick = msg.sendUser?.nick;
    if (nick != null && nick.trim().isNotEmpty) {
      return nick.trim();
    }
    if (senderUid <= 0) {
      return TranslationKeys.conversation.tr;
    }
    return TranslationKeys.userWithId.trParams(<String, String>{
      'uid': '$senderUid',
    });
  }

  String? _findContactKeyForMessage(remote.ContactsMessageData message) {
    final num? remoteContactId = message.contactId;
    if (remoteContactId != null) {
      final int normalized = remoteContactId.toInt();
      for (final LocalConversation item in conversations) {
        final int? storedRemote = item.remoteContactId;
        if (storedRemote != null && storedRemote == normalized) {
          return item.contactId;
        }
      }
    }
    final int? peerUid = message.peerUid;
    if (peerUid != null && peerUid > 0) {
      final String expected = ImRepository.contactKeyFor(peerUid: peerUid);
      for (final LocalConversation item in conversations) {
        if (item.contactId == expected) {
          return item.contactId;
        }
      }
    }
    return null;
  }
}
