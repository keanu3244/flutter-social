import 'dart:convert';

import 'package:drift/drift.dart';

import '../../local/database/app_database.dart';
import '../../models/im_local_models.dart';
import '../../models/im_models.dart' as remote;

/// 消息数据映射器
///
/// 负责 MessageTableData <-> LocalMessage 以及远端消息到数据库实体的转换。
class ImMessageMapper {
  const ImMessageMapper();

  /// 从数据库行映射到领域模型
  LocalMessage mapFromRow(MessageTableData data) {
    Map<String, dynamic> payload;
    try {
      final decoded = jsonDecode(data.richContentJson);
      payload = decoded is Map<String, dynamic> ? decoded : <String, dynamic>{};
    } catch (_) {
      payload = <String, dynamic>{};
    }
    Map<String, String> translations;
    try {
      final decoded = jsonDecode(data.translationsJson);
      if (decoded is Map) {
        translations = decoded.map(
          (key, value) => MapEntry(key.toString(), value?.toString() ?? ''),
        )..removeWhere((key, value) => value.isEmpty);
      } else {
        translations = <String, String>{};
      }
    } catch (_) {
      translations = <String, String>{};
    }
    return LocalMessage(
      rowId: data.id,
      contactId: data.contactId,
      localId: data.localId,
      msgId: data.msgId,
      senderUid: data.senderUid,
      receiverUid: data.receiverUid,
      msgType: remote.ContactsMessageType.fromJson(data.msgType),
      status: MessageStatus.fromValue(data.status),
      sequence: data.sequence,
      createTimeMs: data.createTimeMs,
      updateTimeMs: data.updateTimeMs,
      isRead: data.isRead,
      rawPayload: payload,
      attachmentLocalPath: data.attachmentLocalPath,
      thumbLocalPath: data.thumbLocalPath,
      extraJson: data.extraJson,
      isDeleted: data.isDeleted,
      isSynced: data.isSynced,
      translations: translations,
    );
  }

  /// 从远端消息数据映射到数据库 Companion
  MessageTableCompanion mapRemoteToCompanion(
    String contactId,
    remote.ContactsMessageData message, {
    required int? selfUid,
  }) {
    final int now = DateTime.now().millisecondsSinceEpoch;
    final Map<String, dynamic> payload = message.content?.toJson() ?? {};
    final bool isSelfMessage =
        selfUid != null &&
        message.senderUid != null &&
        message.senderUid == selfUid;
    final MessageStatus status =
        isSelfMessage ? MessageStatus.sent : MessageStatus.delivered;
    final int timestamp = message.updateTimeMs ?? message.createTimeMs ?? now;
    return MessageTableCompanion(
      contactId: Value(contactId),
      localId: const Value.absent(),
      msgId: message.msgId != null ? Value(message.msgId) : const Value.absent(),
      senderUid: Value(message.senderUid),
      receiverUid: Value(message.receiverUid),
      msgType: message.msgType != null
          ? Value(message.msgType!.value)
          : const Value.absent(),
      status: Value(status.value),
      sequence:
          message.msgId != null ? Value(message.msgId) : const Value.absent(),
      createTimeMs: Value(message.createTimeMs ?? timestamp),
      updateTimeMs: Value(timestamp),
      isRead: Value(isSelfMessage),
      richContentJson: Value(jsonEncode(payload)),
      attachmentLocalPath: const Value.absent(),
      thumbLocalPath: const Value.absent(),
      extraJson: const Value.absent(),
      isDeleted: const Value(false),
      isSynced: const Value(true),
    );
  }

  /// 解析远端消息中的"对端" UID，用于会话归属。
  int? resolvePeerUidFromMessage(
    remote.ContactsMessageData message, {
    required int? selfUid,
  }) {
    final int? peerUid = message.peerUid;
    if (peerUid != null && peerUid > 0) {
      if (selfUid != null && peerUid == selfUid) {
        return _resolveOtherUid(message, selfUid) ?? peerUid;
      }
      return peerUid;
    }
    if (selfUid != null) {
      final int? other = _resolveOtherUid(message, selfUid);
      if (other != null) {
        return other;
      }
    }
    return peerUid ?? message.senderUid ?? message.receiverUid;
  }

  /// 在消息记录里寻找非自己的那一方 UID
  int? _resolveOtherUid(remote.ContactsMessageData message, int selfUid) {
    final int? sender = message.senderUid;
    final int? receiver = message.receiverUid;
    if (sender != null && sender != selfUid) {
      return sender;
    }
    if (receiver != null && receiver != selfUid) {
      return receiver;
    }
    return null;
  }

  /// 从消息列表中找出最新的一条
  remote.ContactsMessageData? pickLatestMessage(
    List<remote.ContactsMessageData> messages,
  ) {
    remote.ContactsMessageData? latest;
    int bestTime = -1;
    for (final remote.ContactsMessageData message in messages) {
      final int time = resolveMessageTimestamp(message);
      if (latest == null ||
          time > bestTime ||
          (time == bestTime && (message.msgId ?? 0) > (latest.msgId ?? 0))) {
        latest = message;
        bestTime = time;
      }
    }
    return latest;
  }

  /// 解析消息时间戳
  int resolveMessageTimestamp(remote.ContactsMessageData message) {
    return message.updateTimeMs ??
        message.createTimeMs ??
        DateTime.now().millisecondsSinceEpoch;
  }
}
