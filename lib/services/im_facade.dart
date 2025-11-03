import 'dart:async';

import 'package:get/get.dart';

import '../core/http/request/im.dart' as req;
import '../core/logger/app_logger.dart';
import '../data/models/im_local_models.dart';
import '../data/models/im_models.dart' as remote;
import '../data/repository/im_repository.dart';

/// IM Facade：对外暴露统一的 IM 能力入口，隐藏本地缓存与远端同步细节。
class ImFacade extends GetxService {
  ImFacade({required ImRepository repository}) : _repository = repository;

  static ImFacade get to => Get.find<ImFacade>();

  final ImRepository _repository;

  final RxList<LocalConversation> conversations = <LocalConversation>[].obs;
  final RxInt totalUnread = 0.obs;

  StreamSubscription<List<LocalConversation>>? _conversationSub;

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
  }

  @override
  void onClose() {
    _conversationSub?.cancel();
    super.onClose();
  }

  Stream<List<LocalConversation>> watchConversations() {
    return _repository.watchConversations();
  }

  Stream<List<LocalMessage>> watchMessages(String contactId) {
    return _repository.watchMessages(contactId);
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

  Future<LocalMessage> sendTextMessage({
    required String contactId,
    num? remoteContactId,
    required int peerUid,
    required String text,
    bool isOfficial = false,
    remote.ContactsMessageType messageType = remote.ContactsMessageType.text,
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
      );
    } catch (error, stack) {
      appLogger.e('发送消息失败: $error', error, stack);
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

  Future<void> deleteConversation(String contactId) {
    return _repository.deleteConversationCascade(contactId);
  }

  Future<void> clearLocalMessages(String contactId) {
    return _repository.clearConversationMessages(contactId);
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
}
