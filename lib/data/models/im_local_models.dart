import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'im_models.dart' as remote;

/// 本地消息状态枚举，数值同数据库字段保持一致，便于持久化存储。
enum MessageStatus {
  pending(0),
  sending(1),
  sent(2),
  delivered(3),
  read(4),
  failed(5),
  revoked(6);

  const MessageStatus(this.value);

  final int value;

  static MessageStatus fromValue(int? value) {
    if (value == null) return pending;
    return MessageStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => MessageStatus.pending,
    );
  }
}

/// 本地缓存的会话实体。
class LocalConversation {
  const LocalConversation({
    required this.contactId,
    this.peerUid,
    this.peerName,
    this.peerAvatar,
    this.contactType,
    this.contactBusType,
    this.remoteContactId,
    this.lastMsgLocalId,
    this.lastMsgRemoteId,
    this.lastMsgType,
    this.lastMsgPreview,
    this.lastMsgTimeMs,
    this.lastMsgSenderUid,
    required this.unreadCount,
    required this.unreadGiftCount,
    required this.isOfficial,
    this.versionId,
    this.remoteSyncAt,
    required this.localUpdatedAt,
    this.draftText,
    this.extraJson,
    required this.muteFlag,
  });

  final String contactId;
  final int? peerUid;
  final String? peerName;
  final String? peerAvatar;
  final int? contactType;
  final int? contactBusType;
  final int? remoteContactId;
  final String? lastMsgLocalId;
  final int? lastMsgRemoteId;
  final remote.ContactsMessageType? lastMsgType;
  final String? lastMsgPreview;
  final int? lastMsgTimeMs;
  final int? lastMsgSenderUid;
  final int unreadCount;
  final int unreadGiftCount;
  final bool isOfficial;
  final int? versionId;
  final int? remoteSyncAt;
  final int localUpdatedAt;
  final String? draftText;
  final String? extraJson;
  final bool muteFlag;

  Map<String, dynamic>? get extraMap {
    final String? json = extraJson;
    if (json == null || json.isEmpty) return null;
    try {
      final decoded = jsonDecode(json);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    } catch (_) {
      debugPrint('Failed to decode conversation extraJson');
    }
    return null;
  }

  remote.ContactsMessageData? buildLastMessage() {
    final Map<String, dynamic>? map = extraMap;
    if (map == null) return null;
    final dynamic rawLast = map['lastMsg'];
    if (rawLast is! Map) return null;
    final Map<String, dynamic> last = rawLast.map(
      (key, value) => MapEntry(key.toString(), value),
    );

    Map<String, dynamic> payload = <String, dynamic>{};
    final dynamic rawPayload = last['payload'];
    if (rawPayload is Map) {
      payload = rawPayload.map((key, value) => MapEntry(key.toString(), value));
    }

    final remote.ContactsMessageType? msgType =
        remote.ContactsMessageType.fromJson(last['msgType']);

    return remote.ContactsMessageData(
      contactId: remoteContactId ?? num.tryParse(contactId),
      senderUid: (last['senderUid'] as num?)?.toInt(),
      receiverUid: (last['receiverUid'] as num?)?.toInt(),
      msgId: (last['msgId'] as num?)?.toInt(),
      msgType: msgType,
      createTimeMs: (last['createTimeMs'] as num?)?.toInt(),
      updateTimeMs: (last['updateTimeMs'] as num?)?.toInt(),
      content: payload.isEmpty
          ? null
          : remote.ContactsMessageContentData.fromJson(payload),
    );
  }

  remote.ContactsData toRemoteContactsData() {
    final remote.ContactsMessageData? lastMessage = buildLastMessage();
    final int? remoteId = remoteContactId;
    final int? updateEpoch = lastMsgTimeMs ?? remoteSyncAt;
    final int? updateSeconds = updateEpoch != null ? updateEpoch ~/ 1000 : null;

    return remote.ContactsData(
      contactId: remoteId ?? num.tryParse(contactId),
      contactType: remote.ContactType.fromJson(contactType),
      contactBusType: contactBusType,
      peerUser: peerUid != null || peerName != null || peerAvatar != null
          ? remote.ContactsPeerUserData(
              uid: peerUid,
              nick: peerName,
              portrait: peerAvatar,
              headframe: null,
            )
          : null,
      versionId: versionId,
      updateTime: updateSeconds,
      updateTimeMs: updateEpoch,
      lastMsg: lastMessage,
      unreadGiftCount: unreadGiftCount,
      unreadCount: unreadCount,
      unreadContent: lastMsgPreview,
      isOfficial: isOfficial,
    );
  }
}

/// 本地缓存的消息实体。
class LocalMessage {
  const LocalMessage({
    required this.rowId,
    required this.contactId,
    this.localId,
    this.msgId,
    this.senderUid,
    this.receiverUid,
    this.msgType,
    required this.status,
    this.sequence,
    required this.createTimeMs,
    this.updateTimeMs,
    required this.isRead,
    required this.rawPayload,
    this.attachmentLocalPath,
    this.thumbLocalPath,
    this.extraJson,
    required this.isDeleted,
    required this.isSynced,
    this.translations = const <String, String>{},
  });

  final int rowId;
  final String contactId;
  final String? localId;
  final int? msgId;
  final int? senderUid;
  final int? receiverUid;
  final remote.ContactsMessageType? msgType;
  final MessageStatus status;
  final int? sequence;
  final int createTimeMs;
  final int? updateTimeMs;
  final bool isRead;
  final Map<String, dynamic> rawPayload;
  final String? attachmentLocalPath;
  final String? thumbLocalPath;
  final String? extraJson;
  final bool isDeleted;
  final bool isSynced;
  final Map<String, String> translations;

  Map<String, dynamic>? get extraMap {
    final data = extraJson;
    if (data == null || data.isEmpty) return null;
    try {
      final decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    } catch (_) {
      debugPrint('Failed to decode message extraJson');
    }
    return null;
  }

  remote.ContactsMessageData toRemoteMessage() {
    final Map<String, dynamic> payload = rawPayload.isEmpty
        ? <String, dynamic>{}
        : rawPayload.map((key, value) => MapEntry(key.toString(), value));

    return remote.ContactsMessageData(
      contactId: num.tryParse(contactId),
      senderUid: senderUid,
      receiverUid: receiverUid,
      msgId: msgId,
      msgType: msgType,
      createTimeMs: createTimeMs,
      updateTimeMs: updateTimeMs,
      content: payload.isEmpty
          ? null
          : remote.ContactsMessageContentData.fromJson(payload),
    );
  }

  /// 返回指定语言的翻译结果，若不存在则为 null。
  String? translationFor(String languageCode) {
    if (languageCode.isEmpty) return null;
    return translations[languageCode];
  }
}

/// 会话同步状态。
class LocalSyncState {
  const LocalSyncState({
    required this.contactId,
    this.lastPullMsgSeq,
    this.lastPullTimeMs,
    required this.hasMoreRemote,
    this.syncVersionId,
    this.lastAckMsgId,
    this.lastAckTimeMs,
  });

  final String contactId;
  final int? lastPullMsgSeq;
  final int? lastPullTimeMs;
  final bool hasMoreRemote;
  final int? syncVersionId;
  final int? lastAckMsgId;
  final int? lastAckTimeMs;
}

/// 待补偿任务。
class LocalPendingOperation {
  const LocalPendingOperation({
    required this.id,
    required this.opType,
    this.contactId,
    this.payloadJson,
    required this.retryCount,
    this.nextRetryAt,
    required this.createdAt,
    this.lastError,
  });

  final int id;
  final String opType;
  final String? contactId;
  final String? payloadJson;
  final int retryCount;
  final int? nextRetryAt;
  final int createdAt;
  final String? lastError;

  Map<String, dynamic>? get payloadMap {
    final text = payloadJson;
    if (text == null || text.isEmpty) return null;
    try {
      final decoded = jsonDecode(text);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    } catch (_) {
      debugPrint('Failed to decode pending operation payload');
    }
    return null;
  }
}
