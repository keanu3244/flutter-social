import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/http/request/im.dart' as req;
import '../../services/user_service.dart';
import '../local/database/app_database.dart';
import '../local/database/im_local_data_source.dart';
import '../models/im_local_models.dart';
import '../models/im_models.dart' as remote;
import '../remote/im_remote_data_source.dart';

class ConversationSyncResult {
  const ConversationSyncResult({
    required this.hasMore,
    required this.nextVersionId,
    this.nextBusType,
  });

  final bool hasMore;
  final int nextVersionId;
  final int? nextBusType;
}

/// IM 仓储层：统一封装本地数据库与远端接口，供 Facade 及业务模块调用。
class ImRepository {
  ImRepository({
    required AppDatabase database,
    required ImLocalDataSource local,
    required ImRemoteDataSource remote,
    UserService? userService,
  }) : _db = database,
       _local = local,
       _remote = remote,
       _userService = userService ?? UserService.to;

  final AppDatabase _db;
  final ImLocalDataSource _local;
  final ImRemoteDataSource _remote;
  final UserService _userService;

  int? get _selfUid => _userService.uid;

  static String contactKeyFor({int? peerUid, num? remoteContactId}) {
    if (peerUid != null && peerUid > 0) {
      return 'peer_$peerUid';
    }
    if (remoteContactId != null) {
      return remoteContactId.toString();
    }
    return 'unknown';
  }

  Stream<List<LocalConversation>> watchConversations() {
    return _local.watchConversations().map(
      (rows) => rows.map(_mapConversation).toList(growable: false),
    );
  }

  Future<List<LocalConversation>> getConversations() async {
    final rows = await _local.getConversations();
    return rows.map(_mapConversation).toList(growable: false);
  }

  Stream<List<LocalMessage>> watchMessages(String contactId) {
    return _local
        .watchMessages(contactId)
        .map((rows) => rows.map(_mapMessage).toList(growable: false));
  }

  /// 仅监听最近 [limit] 条消息（倒序取，随后在此转换为升序返回）。
  Stream<List<LocalMessage>> watchRecentMessages(
    String contactId, {
    int limit = 200,
  }) {
    return _local
        .watchRecentMessages(contactId, limit: limit)
        .map(
          (rows) => rows
              .map(_mapMessage)
              .toList(growable: false)
              .reversed
              .toList(growable: false),
        );
  }

  Future<List<LocalMessage>> fetchMessages(
    String contactId, {
    int limit = 30,
    int? beforeRowId,
  }) async {
    final rows = await _local.fetchMessages(
      contactId,
      limit: limit,
      beforeRowId: beforeRowId,
    );
    return rows.map(_mapMessage).toList(growable: false);
  }

  Future<List<LocalMessage>> fetchMessagesByRemoteIds(
    String contactId,
    List<int> msgIds,
  ) async {
    final rows = await _local.getMessagesByRemoteIds(contactId, msgIds);
    return rows.map(_mapMessage).toList(growable: false);
  }

  /// 批量保存翻译结果（事务内合并 JSON）。
  Future<List<LocalMessage>> saveMessageTranslationsBatch(
    List<({int rowId, String languageCode, String translation})> items,
  ) async {
    if (items.isEmpty) return const <LocalMessage>[];
    final List<int> rowIds = items.map((e) => e.rowId).toSet().toList();
    final Map<int, MessageTableData> existing = <int, MessageTableData>{};
    await _db.transaction(() async {
      final rows = await _local.getMessagesByRowIds(rowIds);
      for (final r in rows) {
        existing[r.id] = r;
      }
      for (final item in items) {
        final MessageTableData? row = existing[item.rowId];
        if (row == null) continue;
        Map<String, dynamic> decoded;
        try {
          final dynamic raw = jsonDecode(row.translationsJson);
          decoded = raw is Map<String, dynamic>
              ? Map<String, dynamic>.from(raw)
              : <String, dynamic>{};
        } catch (_) {
          decoded = <String, dynamic>{};
        }
        decoded[item.languageCode] = item.translation.trim();
        await _local.updateMessageByRowId(
          item.rowId,
          MessageTableCompanion(translationsJson: Value(jsonEncode(decoded))),
        );
      }
    });
    // 返回更新后的最新数据快照
    final rows = await _local.getMessagesByRowIds(rowIds);
    return rows.map(_mapMessage).toList(growable: false);
  }

  Future<LocalMessage> insertLocalPendingMessage({
    required String contactId,
    required int peerUid,
    required remote.ContactsMessageType msgType,
    required Map<String, dynamic> payload,
    String? peerName,
    String? peerAvatar,
    bool isOfficial = false,
  }) async {
    final int now = DateTime.now().millisecondsSinceEpoch;
    final int? selfUid = _selfUid;
    final String localId = _db.generateLocalMessageId();

    final MessageTableCompanion companion = MessageTableCompanion(
      contactId: Value(contactId),
      localId: Value(localId),
      msgId: const Value.absent(),
      senderUid: Value(selfUid),
      receiverUid: Value(peerUid),
      msgType: Value(msgType.value),
      status: Value(MessageStatus.pending.value),
      sequence: const Value.absent(),
      createTimeMs: Value(now),
      updateTimeMs: Value(now),
      isRead: const Value(true),
      richContentJson: Value(jsonEncode(payload)),
      attachmentLocalPath: const Value.absent(),
      thumbLocalPath: const Value.absent(),
      extraJson: const Value.absent(),
      isDeleted: const Value(false),
      isSynced: const Value(false),
    );

    final MessageTableData inserted = await _local.insertMessage(companion);

    final ConversationTableCompanion conversation = ConversationTableCompanion(
      contactId: Value(contactId),
      peerUid: Value(peerUid),
      peerName: peerName != null && peerName.isNotEmpty
          ? Value(peerName)
          : const Value.absent(),
      peerAvatar: peerAvatar != null && peerAvatar.isNotEmpty
          ? Value(peerAvatar)
          : const Value.absent(),
      lastMsgLocalId: Value(localId),
      lastMsgRemoteId: const Value.absent(),
      lastMsgType: Value(msgType.value),
      lastMsgPreview: Value(_buildPreviewFromPayload(msgType, payload)),
      lastMsgTimeMs: Value(now),
      lastMsgSenderUid: Value(selfUid),
      unreadCount: const Value(0),
      localUpdatedAt: Value(now),
      remoteContactId: const Value.absent(),
      contactBusType: const Value(0),
      isOfficial: Value(isOfficial),
      extraJson: Value(
        _encodeLastMessageExtra(
          localId: localId,
          msgId: null,
          msgType: msgType,
          senderUid: selfUid,
          receiverUid: peerUid,
          createTimeMs: now,
          updateTimeMs: now,
          payload: payload,
        ),
      ),
    );
    await _local.upsertConversations([conversation]);

    return _mapMessage(inserted);
  }

  /// 插入本地图片消息（仅本地路径，无远程 URL），用于优化图片发送体验。
  /// 消息立即显示在 UI 中，后台再进行上传和发送。
  Future<LocalMessage> insertLocalImageMessage({
    required String contactId,
    required int peerUid,
    required String localPath,
    required int width,
    required int height,
    String? peerName,
    String? peerAvatar,
    bool isOfficial = false,
  }) async {
    final int now = DateTime.now().millisecondsSinceEpoch;
    final int? selfUid = _selfUid;
    final String localId = _db.generateLocalMessageId();

    // payload 中 url 为空，待上传后填充
    final Map<String, dynamic> payload = <String, dynamic>{
      'image_content': <String, dynamic>{
        'url': '',
        'width': width,
        'height': height,
      },
    };

    final MessageTableCompanion companion = MessageTableCompanion(
      contactId: Value(contactId),
      localId: Value(localId),
      msgId: const Value.absent(),
      senderUid: Value(selfUid),
      receiverUid: Value(peerUid),
      msgType: Value(remote.ContactsMessageType.image.value),
      status: Value(MessageStatus.pending.value),
      sequence: const Value.absent(),
      createTimeMs: Value(now),
      updateTimeMs: Value(now),
      isRead: const Value(true),
      richContentJson: Value(jsonEncode(payload)),
      attachmentLocalPath: Value(localPath),
      thumbLocalPath: const Value.absent(),
      extraJson: const Value.absent(),
      isDeleted: const Value(false),
      isSynced: const Value(false),
    );

    final MessageTableData inserted = await _local.insertMessage(companion);

    final ConversationTableCompanion conversation = ConversationTableCompanion(
      contactId: Value(contactId),
      peerUid: Value(peerUid),
      peerName: peerName != null && peerName.isNotEmpty
          ? Value(peerName)
          : const Value.absent(),
      peerAvatar: peerAvatar != null && peerAvatar.isNotEmpty
          ? Value(peerAvatar)
          : const Value.absent(),
      lastMsgLocalId: Value(localId),
      lastMsgRemoteId: const Value.absent(),
      lastMsgType: Value(remote.ContactsMessageType.image.value),
      lastMsgPreview: Value(
        _buildPreviewFromPayload(remote.ContactsMessageType.image, payload),
      ),
      lastMsgTimeMs: Value(now),
      lastMsgSenderUid: Value(selfUid),
      unreadCount: const Value(0),
      localUpdatedAt: Value(now),
      remoteContactId: const Value.absent(),
      contactBusType: const Value(0),
      isOfficial: Value(isOfficial),
      extraJson: Value(
        _encodeLastMessageExtra(
          localId: localId,
          msgId: null,
          msgType: remote.ContactsMessageType.image,
          senderUid: selfUid,
          receiverUid: peerUid,
          createTimeMs: now,
          updateTimeMs: now,
          payload: payload,
        ),
      ),
    );
    await _local.upsertConversations([conversation]);

    return _mapMessage(inserted);
  }

  /// 上传成功后更新消息的远程 URL。
  Future<void> updateImageMessageUrl(int rowId, String remoteUrl) async {
    final MessageTableData? msg = await _local.getMessageByRowId(rowId);
    if (msg == null) return;

    Map<String, dynamic> payload;
    try {
      final decoded = jsonDecode(msg.richContentJson);
      payload = decoded is Map<String, dynamic>
          ? decoded
          : <String, dynamic>{};
    } catch (_) {
      payload = <String, dynamic>{};
    }

    // 更新 image_content.url
    final imageContent = payload['image_content'];
    if (imageContent is Map<String, dynamic>) {
      imageContent['url'] = remoteUrl;
    } else {
      payload['image_content'] = <String, dynamic>{'url': remoteUrl};
    }

    await _local.updateMessageByRowId(
      rowId,
      MessageTableCompanion(richContentJson: Value(jsonEncode(payload))),
    );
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
  }) async {
    final MessageTableData? msg = await _local.getMessageByRowId(rowId);
    if (msg == null) {
      throw StateError('Message not found for rowId: $rowId');
    }

    Map<String, dynamic> payload;
    try {
      final decoded = jsonDecode(msg.richContentJson);
      payload = decoded is Map<String, dynamic>
          ? decoded
          : <String, dynamic>{};
    } catch (_) {
      payload = <String, dynamic>{};
    }

    final num? serverContactId =
        remoteContactId ?? _tryParseContactId(contactId);

    try {
      final remote.ContactsMessageData response;
      if (isOfficial) {
        response = await _remote.sendPeerMessage(
          contactId: serverContactId,
          content: payload,
          msgType: remote.ContactsMessageType.image,
          receiverUid: peerUid,
          from: from,
          roomId: roomId,
        );
      } else {
        response = await _remote.send1v1Message(
          contactId: serverContactId,
          content: payload,
          msgType: remote.ContactsMessageType.image.value,
          receiverUid: peerUid,
          from: from.value,
        );
      }

      final Map<String, dynamic> remotePayload =
          response.content?.toJson() ?? const <String, dynamic>{};
      final int updatedTime =
          response.updateTimeMs ??
          response.createTimeMs ??
          DateTime.now().millisecondsSinceEpoch;

      await _local.updateMessageByRowId(
        rowId,
        MessageTableCompanion(
          msgId: response.msgId != null
              ? Value(response.msgId)
              : const Value.absent(),
          status: Value(MessageStatus.sent.value),
          sequence: response.msgId != null
              ? Value(response.msgId)
              : const Value.absent(),
          updateTimeMs: Value(updatedTime),
          isSynced: const Value(true),
          richContentJson: Value(jsonEncode(remotePayload)),
        ),
      );

      final ConversationTableCompanion conversation = ConversationTableCompanion(
        contactId: Value(contactId),
        peerUid: Value(peerUid),
        peerName: peerName != null && peerName.isNotEmpty
            ? Value(peerName)
            : const Value.absent(),
        peerAvatar: peerAvatar != null && peerAvatar.isNotEmpty
            ? Value(peerAvatar)
            : const Value.absent(),
        lastMsgRemoteId: response.msgId != null
            ? Value(response.msgId)
            : const Value.absent(),
        lastMsgType: Value(remote.ContactsMessageType.image.value),
        lastMsgPreview: Value(
          _buildPreviewFromPayload(remote.ContactsMessageType.image, remotePayload),
        ),
        lastMsgTimeMs: Value(updatedTime),
        lastMsgSenderUid: Value(_selfUid),
        localUpdatedAt: Value(updatedTime),
        remoteContactId: response.contactId != null
            ? Value(response.contactId!.toInt())
            : const Value.absent(),
        isOfficial: Value(isOfficial),
        extraJson: Value(
          _encodeLastMessageExtra(
            localId: null,
            msgId: response.msgId,
            msgType: remote.ContactsMessageType.image,
            senderUid: _selfUid,
            receiverUid: peerUid,
            createTimeMs: response.createTimeMs ?? updatedTime,
            updateTimeMs: updatedTime,
            payload: remotePayload,
          ),
        ),
      );
      await _local.upsertConversations([conversation]);

      final refreshed = await _local.getMessageByRowId(rowId);
      return refreshed != null ? _mapMessage(refreshed) : _mapMessage(msg);
    } catch (error) {
      await _local.updateMessageByRowId(
        rowId,
        MessageTableCompanion(
          status: Value(MessageStatus.failed.value),
          isSynced: const Value(false),
        ),
      );
      rethrow;
    }
  }

  /// 更新消息状态（用于重试前将 failed 改为 pending）。
  Future<void> updateMessageStatus(int rowId, MessageStatus status) async {
    await _local.updateMessageByRowId(
      rowId,
      MessageTableCompanion(status: Value(status.value)),
    );
  }

  /// 根据 rowId 获取本地消息。
  Future<LocalMessage?> getMessageByRowId(int rowId) async {
    final MessageTableData? msg = await _local.getMessageByRowId(rowId);
    return msg != null ? _mapMessage(msg) : null;
  }

  /// 插入本地语音消息（pending 状态），用于优化语音发送体验。
  /// 消息立即显示在 UI 中，后台再进行上传和发送。
  Future<LocalMessage> insertLocalAudioMessage({
    required String contactId,
    required int peerUid,
    required String localPath,
    required int durationSeconds,
    String? peerName,
    String? peerAvatar,
    bool isOfficial = false,
  }) async {
    final int now = DateTime.now().millisecondsSinceEpoch;
    final int? selfUid = _selfUid;
    final String localId = _db.generateLocalMessageId();

    // payload 中 url 为空，待上传后填充
    final Map<String, dynamic> payload = <String, dynamic>{
      'audio_content': <String, dynamic>{
        'url': '',
        'duration': durationSeconds,
      },
    };

    final MessageTableCompanion companion = MessageTableCompanion(
      contactId: Value(contactId),
      localId: Value(localId),
      msgId: const Value.absent(),
      senderUid: Value(selfUid),
      receiverUid: Value(peerUid),
      msgType: Value(remote.ContactsMessageType.audio.value),
      status: Value(MessageStatus.pending.value),
      sequence: const Value.absent(),
      createTimeMs: Value(now),
      updateTimeMs: Value(now),
      isRead: const Value(true),
      richContentJson: Value(jsonEncode(payload)),
      attachmentLocalPath: Value(localPath),
      thumbLocalPath: const Value.absent(),
      extraJson: const Value.absent(),
      isDeleted: const Value(false),
      isSynced: const Value(false),
    );

    final MessageTableData inserted = await _local.insertMessage(companion);

    final ConversationTableCompanion conversation = ConversationTableCompanion(
      contactId: Value(contactId),
      peerUid: Value(peerUid),
      peerName: peerName != null && peerName.isNotEmpty
          ? Value(peerName)
          : const Value.absent(),
      peerAvatar: peerAvatar != null && peerAvatar.isNotEmpty
          ? Value(peerAvatar)
          : const Value.absent(),
      lastMsgLocalId: Value(localId),
      lastMsgRemoteId: const Value.absent(),
      lastMsgType: Value(remote.ContactsMessageType.audio.value),
      lastMsgPreview: Value(
        _buildPreviewFromPayload(remote.ContactsMessageType.audio, payload),
      ),
      lastMsgTimeMs: Value(now),
      lastMsgSenderUid: Value(selfUid),
      unreadCount: const Value(0),
      localUpdatedAt: Value(now),
      remoteContactId: const Value.absent(),
      contactBusType: const Value(0),
      isOfficial: Value(isOfficial),
      extraJson: Value(
        _encodeLastMessageExtra(
          localId: localId,
          msgId: null,
          msgType: remote.ContactsMessageType.audio,
          senderUid: selfUid,
          receiverUid: peerUid,
          createTimeMs: now,
          updateTimeMs: now,
          payload: payload,
        ),
      ),
    );
    await _local.upsertConversations([conversation]);

    return _mapMessage(inserted);
  }

  /// 上传成功后更新语音消息的远程 URL。
  Future<void> updateAudioMessageUrl(int rowId, String remoteUrl) async {
    final MessageTableData? msg = await _local.getMessageByRowId(rowId);
    if (msg == null) return;

    Map<String, dynamic> payload;
    try {
      final decoded = jsonDecode(msg.richContentJson);
      payload = decoded is Map<String, dynamic>
          ? decoded
          : <String, dynamic>{};
    } catch (_) {
      payload = <String, dynamic>{};
    }

    // 更新 audio_content.url
    final audioContent = payload['audio_content'];
    if (audioContent is Map<String, dynamic>) {
      audioContent['url'] = remoteUrl;
    } else {
      payload['audio_content'] = <String, dynamic>{'url': remoteUrl};
    }

    await _local.updateMessageByRowId(
      rowId,
      MessageTableCompanion(richContentJson: Value(jsonEncode(payload))),
    );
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
  }) async {
    final MessageTableData? msg = await _local.getMessageByRowId(rowId);
    if (msg == null) {
      throw StateError('Message not found for rowId: $rowId');
    }

    Map<String, dynamic> payload;
    try {
      final decoded = jsonDecode(msg.richContentJson);
      payload = decoded is Map<String, dynamic>
          ? decoded
          : <String, dynamic>{};
    } catch (_) {
      payload = <String, dynamic>{};
    }

    final num? serverContactId =
        remoteContactId ?? _tryParseContactId(contactId);

    try {
      final remote.ContactsMessageData response;
      if (isOfficial) {
        response = await _remote.sendPeerMessage(
          contactId: serverContactId,
          content: payload,
          msgType: remote.ContactsMessageType.audio,
          receiverUid: peerUid,
          from: from,
          roomId: roomId,
        );
      } else {
        response = await _remote.send1v1Message(
          contactId: serverContactId,
          content: payload,
          msgType: remote.ContactsMessageType.audio.value,
          receiverUid: peerUid,
          from: from.value,
        );
      }

      final Map<String, dynamic> remotePayload =
          response.content?.toJson() ?? const <String, dynamic>{};
      final int updatedTime =
          response.updateTimeMs ??
          response.createTimeMs ??
          DateTime.now().millisecondsSinceEpoch;

      await _local.updateMessageByRowId(
        rowId,
        MessageTableCompanion(
          msgId: response.msgId != null
              ? Value(response.msgId)
              : const Value.absent(),
          status: Value(MessageStatus.sent.value),
          sequence: response.msgId != null
              ? Value(response.msgId)
              : const Value.absent(),
          updateTimeMs: Value(updatedTime),
          isSynced: const Value(true),
          richContentJson: Value(jsonEncode(remotePayload)),
        ),
      );

      final ConversationTableCompanion conversation = ConversationTableCompanion(
        contactId: Value(contactId),
        peerUid: Value(peerUid),
        peerName: peerName != null && peerName.isNotEmpty
            ? Value(peerName)
            : const Value.absent(),
        peerAvatar: peerAvatar != null && peerAvatar.isNotEmpty
            ? Value(peerAvatar)
            : const Value.absent(),
        lastMsgRemoteId: response.msgId != null
            ? Value(response.msgId)
            : const Value.absent(),
        lastMsgType: Value(remote.ContactsMessageType.audio.value),
        lastMsgPreview: Value(
          _buildPreviewFromPayload(remote.ContactsMessageType.audio, remotePayload),
        ),
        lastMsgTimeMs: Value(updatedTime),
        lastMsgSenderUid: Value(_selfUid),
        localUpdatedAt: Value(updatedTime),
        remoteContactId: response.contactId != null
            ? Value(response.contactId!.toInt())
            : const Value.absent(),
        isOfficial: Value(isOfficial),
        extraJson: Value(
          _encodeLastMessageExtra(
            localId: null,
            msgId: response.msgId,
            msgType: remote.ContactsMessageType.audio,
            senderUid: _selfUid,
            receiverUid: peerUid,
            createTimeMs: response.createTimeMs ?? updatedTime,
            updateTimeMs: updatedTime,
            payload: remotePayload,
          ),
        ),
      );
      await _local.upsertConversations([conversation]);

      final refreshed = await _local.getMessageByRowId(rowId);
      return refreshed != null ? _mapMessage(refreshed) : _mapMessage(msg);
    } catch (error) {
      await _local.updateMessageByRowId(
        rowId,
        MessageTableCompanion(
          status: Value(MessageStatus.failed.value),
          isSynced: const Value(false),
        ),
      );
      rethrow;
    }
  }

  Future<void> cacheRemoteConversations(
    List<remote.ContactsData> remotes,
  ) async {
    if (remotes.isEmpty) return;
    final int now = DateTime.now().millisecondsSinceEpoch;
    final companions = remotes
        .map((e) => _mapConversationCompanion(e, now: now))
        .whereType<ConversationTableCompanion>()
        .toList(growable: false);
    if (companions.isEmpty) return;
    await _local.upsertConversations(companions);
  }

  Future<void> cacheRemoteMessages(
    String contactId,
    List<remote.ContactsMessageData> messages,
  ) async {
    if (messages.isEmpty) return;
    final companions = messages
        .map((e) => _mapRemoteMessageToCompanion(contactId, e))
        .toList(growable: false);
    await _local.insertMessages(companions);

    final remote.ContactsMessageData? latest = _pickLatestMessage(messages);
    if (latest == null) return;

    final Map<String, dynamic> remotePayload =
        latest.content?.toJson() ?? const <String, dynamic>{};
    final int latestTime = _resolveMessageTimestamp(latest);
    final ConversationTableData? existing = await _local.getConversation(
      contactId,
    );
    final int? existingTime =
        existing?.lastMsgTimeMs ?? existing?.localUpdatedAt;
    if (existingTime != null && latestTime < existingTime) {
      return;
    }
    if (existingTime != null &&
        latestTime == existingTime &&
        existing?.lastMsgRemoteId != null &&
        latest.msgId != null &&
        latest.msgId! <= existing!.lastMsgRemoteId!) {
      return;
    }

    // 礼物等特殊消息可能带上 peerUid=自己，这里兜底解析真正的对端 UID。
    final int? latestPeerUid = _resolvePeerUidFromMessage(latest);

    // 提取对端用户的头像和昵称（仅当消息发送者是对端用户时）
    String? peerName;
    String? peerAvatar;
    final int? senderUid = latest.senderUid;
    if (senderUid != null && senderUid == latestPeerUid) {
      // 消息发送者是对端用户，从 sendUser 中提取信息
      peerName = latest.sendUser?.nick;
      peerAvatar = latest.sendUser?.portrait;
    }

    final ConversationTableCompanion conversation = ConversationTableCompanion(
      contactId: Value(contactId),
      peerUid: latestPeerUid != null
          ? Value(latestPeerUid)
          : const Value.absent(),
      peerName: peerName != null && peerName.isNotEmpty
          ? Value(peerName)
          : const Value.absent(),
      peerAvatar: peerAvatar != null && peerAvatar.isNotEmpty
          ? Value(peerAvatar)
          : const Value.absent(),
      lastMsgRemoteId: Value(latest.msgId),
      lastMsgType: latest.msgType != null
          ? Value(latest.msgType!.value)
          : const Value.absent(),
      lastMsgPreview: Value(
        _buildPreviewFromPayload(latest.msgType, remotePayload),
      ),
      lastMsgTimeMs: Value(latestTime),
      lastMsgSenderUid: Value(latest.senderUid),
      localUpdatedAt: Value(latestTime),
      remoteContactId: latest.contactId != null
          ? Value(latest.contactId!.toInt())
          : const Value.absent(),
      extraJson: Value(
        _encodeLastMessageExtra(
          localId: null,
          msgId: latest.msgId,
          msgType: latest.msgType,
          senderUid: latest.senderUid,
          receiverUid: latest.receiverUid,
          createTimeMs: latest.createTimeMs ?? latestTime,
          updateTimeMs: latestTime,
          payload: remotePayload,
        ),
      ),
    );
    await _local.upsertConversations([conversation]);
  }

  Future<LocalMessage> sendPeerMessage({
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
    final LocalMessage pending = await insertLocalPendingMessage(
      contactId: contactId,
      peerUid: peerUid,
      msgType: msgType,
      payload: payload,
      peerName: peerName,
      peerAvatar: peerAvatar,
      isOfficial: isOfficial,
    );

    final num? serverContactId =
        remoteContactId ?? _tryParseContactId(contactId);
    try {
      final remote.ContactsMessageData response;
      if (isOfficial) {
        response = await _remote.sendPeerMessage(
          contactId: serverContactId,
          content: payload,
          msgType: msgType,
          receiverUid: peerUid,
          from: from,
          roomId: roomId,
        );
      } else {
        response = await _remote.send1v1Message(
          contactId: serverContactId,
          content: payload,
          msgType: msgType.value,
          receiverUid: peerUid,
          from: from.value,
        );
      }

      final Map<String, dynamic> remotePayload =
          response.content?.toJson() ?? const <String, dynamic>{};
      final int updatedTime =
          response.updateTimeMs ??
          response.createTimeMs ??
          DateTime.now().millisecondsSinceEpoch;

      await _local.updateMessageByRowId(
        pending.rowId,
        MessageTableCompanion(
          msgId: response.msgId != null
              ? Value(response.msgId)
              : const Value.absent(),
          status: Value(MessageStatus.sent.value),
          sequence: response.msgId != null
              ? Value(response.msgId)
              : const Value.absent(),
          updateTimeMs: Value(updatedTime),
          isSynced: const Value(true),
          richContentJson: Value(jsonEncode(remotePayload)),
        ),
      );

      final ConversationTableCompanion conversation =
          ConversationTableCompanion(
            contactId: Value(contactId),
            peerUid: Value(peerUid),
            peerName: peerName != null && peerName.isNotEmpty
                ? Value(peerName)
                : const Value.absent(),
            peerAvatar: peerAvatar != null && peerAvatar.isNotEmpty
                ? Value(peerAvatar)
                : const Value.absent(),
            lastMsgRemoteId: response.msgId != null
                ? Value(response.msgId)
                : const Value.absent(),
            lastMsgType: Value(msgType.value),
            lastMsgPreview: Value(
              _buildPreviewFromPayload(msgType, remotePayload),
            ),
            lastMsgTimeMs: Value(updatedTime),
            lastMsgSenderUid: Value(_selfUid),
            localUpdatedAt: Value(updatedTime),
            remoteContactId: response.contactId != null
                ? Value(response.contactId!.toInt())
                : const Value.absent(),
            isOfficial: Value(isOfficial),
            extraJson: Value(
              _encodeLastMessageExtra(
                localId: null,
                msgId: response.msgId,
                msgType: msgType,
                senderUid: _selfUid,
                receiverUid: peerUid,
                createTimeMs: response.createTimeMs ?? updatedTime,
                updateTimeMs: updatedTime,
                payload: remotePayload,
              ),
            ),
          );
      await _local.upsertConversations([conversation]);

      final refreshed = await _local.getMessageByRowId(pending.rowId);
      return refreshed != null ? _mapMessage(refreshed) : pending;
    } catch (error) {
      await _local.updateMessageByRowId(
        pending.rowId,
        MessageTableCompanion(
          status: Value(MessageStatus.failed.value),
          isSynced: const Value(false),
        ),
      );
      rethrow;
    }
  }

  Future<void> markConversationRead(String contactId) {
    return _local.markConversationRead(contactId);
  }

  /// 长链新消息触发时增加本地会话未读数。
  Future<void> increaseConversationUnread(String contactId, {int step = 1}) {
    return _local.increaseConversationUnread(contactId, step: step);
  }

  Future<void> updateConversationPeerProfile(
    String contactId, {
    int? peerUid,
    String? peerName,
    String? peerAvatar,
    bool? isOfficial,
  }) async {
    if (peerUid == null &&
        peerName == null &&
        peerAvatar == null &&
        isOfficial == null) {
      return;
    }
    final ConversationTableCompanion updates = ConversationTableCompanion(
      peerUid: peerUid != null ? Value(peerUid) : const Value.absent(),
      peerName: peerName != null ? Value(peerName) : const Value.absent(),
      peerAvatar: peerAvatar != null ? Value(peerAvatar) : const Value.absent(),
      isOfficial: isOfficial != null ? Value(isOfficial) : const Value.absent(),
    );
    await _local.updateConversation(contactId, updates);
  }

  Future<void> deleteConversationCascade(String contactId) {
    return _local.deleteConversationCascade(contactId);
  }

  Future<void> clearConversationMessages(String contactId) {
    return _local.clearMessagesForContact(contactId);
  }

  /// 缓存单条消息的翻译结果。
  Future<LocalMessage?> saveMessageTranslation({
    required int rowId,
    required String languageCode,
    required String translation,
  }) async {
    final MessageTableData? existing = await _local.getMessageByRowId(rowId);
    if (existing == null) return null;
    Map<String, dynamic> decoded;
    try {
      final dynamic raw = jsonDecode(existing.translationsJson);
      decoded = raw is Map<String, dynamic>
          ? Map<String, dynamic>.from(raw)
          : <String, dynamic>{};
    } catch (_) {
      decoded = <String, dynamic>{};
    }
    final String trimmed = translation.trim();
    decoded[languageCode] = trimmed;
    await _local.updateMessageByRowId(
      rowId,
      MessageTableCompanion(translationsJson: Value(jsonEncode(decoded))),
    );
    final MessageTableData? updated = await _local.getMessageByRowId(rowId);
    return updated != null ? _mapMessage(updated) : null;
  }

  Future<ConversationSyncResult> syncConversationsFromRemote({
    required int pageSize,
    required int versionId,
    req.Direction direction = req.Direction.forward,
    int? lastBusType,
  }) async {
    final res = await _remote.fetchConversations(
      size: pageSize,
      versionId: versionId,
      direction: direction,
      lastBusType: lastBusType,
    );
    await cacheRemoteConversations(res.contacts ?? const []);
    return ConversationSyncResult(
      hasMore: res.hasMore == remote.ContactsHasMore.yes,
      nextVersionId: res.nextVersionId ?? versionId,
      nextBusType: res.nextBusType,
    );
  }

  LocalConversation _mapConversation(ConversationTableData data) {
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

  LocalMessage _mapMessage(MessageTableData data) {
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

  ConversationTableCompanion? _mapConversationCompanion(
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
      lastMsgType: msgType != null
          ? Value(msgType.value)
          : const Value.absent(),
      lastMsgPreview: Value(_buildPreviewFromPayload(msgType, jsonPayload)),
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
              _encodeLastMessageExtra(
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

  MessageTableCompanion _mapRemoteMessageToCompanion(
    String contactId,
    remote.ContactsMessageData message,
  ) {
    final int now = DateTime.now().millisecondsSinceEpoch;
    final Map<String, dynamic> payload = message.content?.toJson() ?? {};
    final int? selfUid = _selfUid;
    final bool isSelfMessage =
        selfUid != null &&
        message.senderUid != null &&
        message.senderUid == selfUid;
    final MessageStatus status = isSelfMessage
        ? MessageStatus.sent
        : MessageStatus.delivered;
    final int timestamp = message.updateTimeMs ?? message.createTimeMs ?? now;
    return MessageTableCompanion(
      contactId: Value(contactId),
      localId: const Value.absent(),
      msgId: message.msgId != null
          ? Value(message.msgId)
          : const Value.absent(),
      senderUid: Value(message.senderUid),
      receiverUid: Value(message.receiverUid),
      msgType: message.msgType != null
          ? Value(message.msgType!.value)
          : const Value.absent(),
      status: Value(status.value),
      sequence: message.msgId != null
          ? Value(message.msgId)
          : const Value.absent(),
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

  /// 解析远端消息中的“对端” UID，用于会话归属。
  /// 优先使用 peerUid，若它指向自身则回退到 sender/receiver。
  int? _resolvePeerUidFromMessage(remote.ContactsMessageData message) {
    final int? selfUid = _selfUid;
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

  /// 在消息记录里寻找非自己的那一方 UID。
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

  remote.ContactsMessageData? _pickLatestMessage(
    List<remote.ContactsMessageData> messages,
  ) {
    remote.ContactsMessageData? latest;
    int bestTime = -1;
    for (final remote.ContactsMessageData message in messages) {
      final int time = _resolveMessageTimestamp(message);
      if (latest == null ||
          time > bestTime ||
          (time == bestTime && (message.msgId ?? 0) > (latest.msgId ?? 0))) {
        latest = message;
        bestTime = time;
      }
    }
    return latest;
  }

  int _resolveMessageTimestamp(remote.ContactsMessageData message) {
    return message.updateTimeMs ??
        message.createTimeMs ??
        DateTime.now().millisecondsSinceEpoch;
  }

  String? _buildPreviewFromPayload(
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

  String _encodeLastMessageExtra({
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

  num? _tryParseContactId(String raw) {
    return num.tryParse(raw);
  }

  Future<void> clearAll() {
    return _local.clearAll();
  }
}
