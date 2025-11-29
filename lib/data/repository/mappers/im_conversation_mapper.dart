import 'dart:convert';

import 'package:drift/drift.dart';

import '../../local/database/app_database.dart';
import '../../models/im_local_models.dart';
import '../../models/im_models.dart' as remote;
import '../im_repository.dart';

/// 会话数据映射器
///
/// 负责 ConversationTableData <-> LocalConversation 以及远端会话到数据库实体的转换。
class ImConversationMapper {
  const ImConversationMapper();

  /// 从数据库行映射到领域模型
  LocalConversation mapFromRow(ConversationTableData data) {
    return LocalConversation(
      contactId: data.contactId,
      peerUid: data.peerUid,
      peerName: data.peerName,
      peerAvatar: data.peerAvatar,
      contactType: data.contactType,
      contactBusType: data.contactBusType,
      remoteContactId: data.remoteContactId,
      lastMsgLocalId: data.lastMsgLocalId,
      lastMsgRemoteId: data.lastMsgRemoteId,
      lastMsgType: remote.ContactsMessageType.fromJson(data.lastMsgType),
      lastMsgPreview: data.lastMsgPreview,
      lastMsgTimeMs: data.lastMsgTimeMs,
      lastMsgSenderUid: data.lastMsgSenderUid,
      unreadCount: data.unreadCount,
      unreadGiftCount: data.unreadGiftCount,
      isOfficial: data.isOfficial,
      versionId: data.versionId,
      remoteSyncAt: data.remoteSyncAt,
      localUpdatedAt: data.localUpdatedAt,
      draftText: data.draftText,
      extraJson: data.extraJson,
      muteFlag: data.muteFlag,
    );
  }

  /// 从远端会话数据映射到数据库 Companion
  ConversationTableCompanion? mapRemoteToCompanion(
    remote.ContactsData data, {
    required int now,
  }) {
    final num? contactId = data.contactId;
    final remote.ContactsPeerUserData? peer = data.peerUser;
    final int? peerUid = peer?.uid;
    if (contactId == null && peerUid == null) {
      return null;
    }
    final String normalizedContactId = ImRepository.contactKeyFor(
      peerUid: peerUid,
      remoteContactId: contactId,
    );
    final remote.ContactsMessageData? lastMsg = data.lastMsg;
    final Map<String, dynamic> jsonPayload = lastMsg?.content?.toJson() ?? {};
    final remote.ContactsMessageType? msgType = lastMsg?.msgType;
    final int? lastTime =
        lastMsg?.updateTimeMs ?? lastMsg?.createTimeMs ?? data.updateTimeMs;

    return ConversationTableCompanion(
      contactId: Value(normalizedContactId),
      peerUid: peerUid != null ? Value(peerUid) : const Value.absent(),
      peerName: peer?.nick != null ? Value(peer!.nick) : const Value.absent(),
      peerAvatar: peer?.portrait != null
          ? Value(peer!.portrait)
          : const Value.absent(),
      contactType: data.contactType != null
          ? Value(data.contactType!.value)
          : const Value.absent(),
      contactBusType: data.contactBusType != null
          ? Value(data.contactBusType!)
          : const Value.absent(),
      lastMsgLocalId: const Value.absent(),
      lastMsgRemoteId: lastMsg?.msgId != null
          ? Value(lastMsg!.msgId)
          : const Value.absent(),
      lastMsgType: msgType != null ? Value(msgType.value) : const Value.absent(),
      lastMsgPreview: Value(buildPreviewFromPayload(msgType, jsonPayload)),
      lastMsgTimeMs: lastTime != null ? Value(lastTime) : const Value.absent(),
      lastMsgSenderUid: lastMsg?.senderUid != null
          ? Value(lastMsg!.senderUid)
          : const Value.absent(),
      unreadCount: Value(data.unreadCount ?? 0),
      unreadGiftCount: Value(data.unreadGiftCount ?? 0),
      isOfficial: Value(data.isOfficial ?? false),
      versionId: Value(data.versionId),
      remoteSyncAt: Value(data.updateTimeMs),
      localUpdatedAt: Value(now),
      draftText: const Value.absent(),
      remoteContactId: contactId != null
          ? Value(contactId.toInt())
          : const Value.absent(),
      extraJson: lastMsg != null
          ? Value(
              encodeLastMessageExtra(
                localId: null,
                msgId: lastMsg.msgId,
                msgType: lastMsg.msgType,
                senderUid: lastMsg.senderUid,
                receiverUid: lastMsg.receiverUid,
                createTimeMs:
                    lastMsg.createTimeMs ?? lastMsg.updateTimeMs ?? now,
                updateTimeMs: lastMsg.updateTimeMs ?? now,
                payload: jsonPayload,
              ),
            )
          : const Value.absent(),
      muteFlag: const Value(false),
    );
  }

  /// 根据消息类型和内容构建预览文本
  String? buildPreviewFromPayload(
    remote.ContactsMessageType? type,
    Map<String, dynamic> payload,
  ) {
    if (type == null) return null;
    switch (type) {
      case remote.ContactsMessageType.text:
        final Object? textContent = payload['text_content'];
        if (textContent is Map) {
          final Object? content = textContent['content'];
          if (content is String && content.isNotEmpty) {
            return content;
          }
        }
        return null;
      case remote.ContactsMessageType.tips:
        final Object? tipsContent = payload['tips_content'];
        if (tipsContent is Map) {
          final Object? tips = tipsContent['tips'];
          if (tips is String && tips.isNotEmpty) {
            return tips;
          }
        }
        return null;
      default:
        return null;
    }
  }

  /// 编码最后一条消息的扩展信息
  String encodeLastMessageExtra({
    String? localId,
    int? msgId,
    remote.ContactsMessageType? msgType,
    int? senderUid,
    int? receiverUid,
    required int createTimeMs,
    required int updateTimeMs,
    required Map<String, dynamic> payload,
  }) {
    final Map<String, dynamic> data = <String, dynamic>{
      if (localId != null) 'localId': localId,
      if (msgId != null) 'msgId': msgId,
      'msgType': msgType?.value,
      if (senderUid != null) 'senderUid': senderUid,
      if (receiverUid != null) 'receiverUid': receiverUid,
      'createTimeMs': createTimeMs,
      'updateTimeMs': updateTimeMs,
      'payload': payload,
    };
    return jsonEncode({'lastMsg': data});
  }
}
