import 'dart:async';

import 'package:drift/drift.dart';

import 'app_database.dart';

/// 提供本地数据库的读写封装，统一处理事务与批量操作。
class ImLocalDataSource {
  ImLocalDataSource(this._db);

  final AppDatabase _db;

  /// 监听全部会话，按最后消息时间排序并实时更新。
  Stream<List<ConversationTableData>> watchConversations() {
    final query = (_db.select(_db.conversationTable)
      ..orderBy([
        (tbl) => OrderingTerm(
          expression: tbl.contactBusType.equals(100),
          mode: OrderingMode.desc,
        ),
        (tbl) => OrderingTerm(
          expression: tbl.contactBusType.equals(50),
          mode: OrderingMode.desc,
        ),
        (tbl) => OrderingTerm(
          expression: tbl.lastMsgTimeMs,
          mode: OrderingMode.desc,
        ),
        (tbl) => OrderingTerm(
          expression: tbl.localUpdatedAt,
          mode: OrderingMode.desc,
        ),
      ]));
    return query.watch();
  }

  /// 读取当前全部会话快照。
  Future<List<ConversationTableData>> getConversations() {
    final query = (_db.select(_db.conversationTable)
      ..orderBy([
        (tbl) => OrderingTerm(
          expression: tbl.contactBusType.equals(100),
          mode: OrderingMode.desc,
        ),
        (tbl) => OrderingTerm(
          expression: tbl.contactBusType.equals(50),
          mode: OrderingMode.desc,
        ),
        (tbl) => OrderingTerm(
          expression: tbl.lastMsgTimeMs,
          mode: OrderingMode.desc,
        ),
        (tbl) => OrderingTerm(
          expression: tbl.localUpdatedAt,
          mode: OrderingMode.desc,
        ),
      ]));
    return query.get();
  }

  /// 读取单个会话。
  Future<ConversationTableData?> getConversation(String contactId) {
    return (_db.select(_db.conversationTable)
          ..where((tbl) => tbl.contactId.equals(contactId))
          ..limit(1))
        .getSingleOrNull();
  }

  /// 批量插入或更新会话信息。
  Future<void> upsertConversations(
    List<ConversationTableCompanion> companions,
  ) async {
    if (companions.isEmpty) return;
    await _db.batch((batch) {
      batch.insertAllOnConflictUpdate(_db.conversationTable, companions);
    });
  }

  /// 更新单个会话字段，传入需要修改的 Companion。
  Future<void> updateConversation(
    String contactId,
    ConversationTableCompanion updates,
  ) async {
    await (_db.update(
      _db.conversationTable,
    )..where((tbl) => tbl.contactId.equals(contactId))).write(updates);
  }

  /// 监听指定会话的消息列表（按时间升序）。
  Stream<List<MessageTableData>> watchMessages(String contactId) {
    final query = (_db.select(_db.messageTable)
      ..where((tbl) => tbl.contactId.equals(contactId))
      ..orderBy([
        (tbl) =>
            OrderingTerm(expression: tbl.createTimeMs, mode: OrderingMode.asc),
        (tbl) => OrderingTerm(expression: tbl.id, mode: OrderingMode.asc),
      ]));
    return query.watch();
  }

  /// 仅监听最近 [limit] 条消息（按时间倒序取，再在上层反转为升序渲染）。
  Stream<List<MessageTableData>> watchRecentMessages(
    String contactId, {
    int limit = 200,
  }) {
    final query = (_db.select(_db.messageTable)
      ..where((tbl) => tbl.contactId.equals(contactId))
      ..orderBy([
        (tbl) => OrderingTerm(
              expression: tbl.createTimeMs,
              mode: OrderingMode.desc,
            ),
        (tbl) => OrderingTerm(
              expression: tbl.id,
              mode: OrderingMode.desc,
            ),
      ])
      ..limit(limit));
    return query.watch();
  }

  /// 按远端 msgId 列表读取本地消息（升序返回）。
  Future<List<MessageTableData>> getMessagesByRemoteIds(
    String contactId,
    List<int> msgIds,
  ) async {
    if (msgIds.isEmpty) return <MessageTableData>[];
    final query = (_db.select(_db.messageTable)
      ..where((tbl) =>
          tbl.contactId.equals(contactId) & tbl.msgId.isIn(msgIds))
      ..orderBy([
        (tbl) => OrderingTerm(
              expression: tbl.createTimeMs,
              mode: OrderingMode.asc,
            ),
        (tbl) => OrderingTerm(
              expression: tbl.id,
              mode: OrderingMode.asc,
            ),
      ]));
    return query.get();
  }

  /// 按自增 rowId 列表批量读取。
  Future<List<MessageTableData>> getMessagesByRowIds(List<int> rowIds) async {
    if (rowIds.isEmpty) return <MessageTableData>[];
    final query = (_db.select(_db.messageTable)
      ..where((tbl) => tbl.id.isIn(rowIds))
      ..orderBy([(tbl) => OrderingTerm(expression: tbl.id)]));
    return query.get();
  }

  /// 分页读取消息，默认按照时间倒序。
  Future<List<MessageTableData>> fetchMessages(
    String contactId, {
    int limit = 30,
    int? beforeRowId,
  }) {
    final query = (_db.select(_db.messageTable)
      ..where((tbl) => tbl.contactId.equals(contactId))
      ..orderBy([
        (tbl) =>
            OrderingTerm(expression: tbl.createTimeMs, mode: OrderingMode.desc),
        (tbl) => OrderingTerm(expression: tbl.id, mode: OrderingMode.desc),
      ])
      ..limit(limit));

    if (beforeRowId != null) {
      query.where((tbl) => tbl.id.isSmallerThanValue(beforeRowId));
    }
    return query.get();
  }

  /// 写入单条消息并返回完整数据。
  Future<MessageTableData> insertMessage(MessageTableCompanion data) async {
    return _db.into(_db.messageTable).insertReturning(data);
  }

  /// 根据自增主键获取消息。
  Future<MessageTableData?> getMessageByRowId(int rowId) {
    return (_db.select(_db.messageTable)
          ..where((tbl) => tbl.id.equals(rowId))
          ..limit(1))
        .getSingleOrNull();
  }

  /// 批量写入消息：按唯一键 (contact_id,msg_id) 做 upsert，避免覆盖 translations_json。
  /// - 有 msg_id：先 UPDATE（按 contact_id+msg_id），若无行更新再 INSERT。
  /// - 无 msg_id：直接 INSERT（用于本地临时消息等场景）。
  Future<void> insertMessages(List<MessageTableCompanion> messages) async {
    if (messages.isEmpty) return;
    await _db.transaction(() async {
      for (final MessageTableCompanion m in messages) {
        final String contactId = m.contactId.value;
        final int? msgId = m.msgId.present ? m.msgId.value : null;
        if (msgId != null) {
          final int updated =
              await updateMessageByRemoteId(contactId, msgId, m);
          if (updated == 0) {
            await _db
                .into(_db.messageTable)
                .insert(m, mode: InsertMode.insert);
          }
        } else {
          await _db
              .into(_db.messageTable)
              .insert(m, mode: InsertMode.insert);
        }
      }
    });
  }

  /// 通过自增主键更新消息。
  Future<int> updateMessageByRowId(int rowId, MessageTableCompanion updated) {
    return (_db.update(
      _db.messageTable,
    )..where((tbl) => tbl.id.equals(rowId))).write(updated);
  }

  /// 通过本地临时 ID 更新消息（用于发送流程回填状态）。
  Future<int> updateMessageByLocalId(
    String localId,
    MessageTableCompanion updated,
  ) {
    return (_db.update(
      _db.messageTable,
    )..where((tbl) => tbl.localId.equals(localId))).write(updated);
  }

  /// 通过远端消息 ID 更新。
  Future<int> updateMessageByRemoteId(
    String contactId,
    int msgId,
    MessageTableCompanion updated,
  ) {
    return (_db.update(_db.messageTable)..where(
          (tbl) => tbl.contactId.equals(contactId) & tbl.msgId.equals(msgId),
        ))
        .write(updated);
  }

  /// 删除指定会话，关联的消息与同步记录一并清理。
  Future<void> deleteConversationCascade(String contactId) async {
    await _db.transaction(() async {
      await (_db.delete(
        _db.messageTable,
      )..where((tbl) => tbl.contactId.equals(contactId))).go();
      await (_db.delete(
        _db.pendingOperationTable,
      )..where((tbl) => tbl.contactId.equals(contactId))).go();
      await (_db.delete(
        _db.syncStateTable,
      )..where((tbl) => tbl.contactId.equals(contactId))).go();
      await (_db.delete(
        _db.conversationTable,
      )..where((tbl) => tbl.contactId.equals(contactId))).go();
    });
  }

  /// 将会话所有消息标记为已读，并清零未读数。
  Future<void> markConversationRead(String contactId) async {
    await _db.transaction(() async {
      await (_db.update(_db.messageTable)..where(
            (tbl) => tbl.contactId.equals(contactId) & tbl.isRead.equals(false),
          ))
          .write(
            const MessageTableCompanion(isRead: Value(true), status: Value(4)),
          );
      await (_db.update(_db.conversationTable)
            ..where((tbl) => tbl.contactId.equals(contactId)))
          .write(const ConversationTableCompanion(unreadCount: Value(0)));
    });
  }

  /// 增加会话未读数，默认按条数累加（仅用于长链新消息回调）。
  Future<void> increaseConversationUnread(
    String contactId, {
    int step = 1,
  }) async {
    if (step <= 0) return;
    await _db.transaction(() async {
      final ConversationTableData? existing = await getConversation(contactId);
      if (existing == null) return;
      final int nextUnread = existing.unreadCount + step;
      await (_db.update(_db.conversationTable)
            ..where((tbl) => tbl.contactId.equals(contactId)))
          .write(ConversationTableCompanion(unreadCount: Value(nextUnread)));
    });
  }

  /// 清空指定会话的全部消息，并重置摘要字段。
  Future<void> clearMessagesForContact(String contactId) async {
    await _db.transaction(() async {
      await (_db.delete(
        _db.messageTable,
      )..where((tbl) => tbl.contactId.equals(contactId))).go();
      await (_db.update(
        _db.conversationTable,
      )..where((tbl) => tbl.contactId.equals(contactId))).write(
        const ConversationTableCompanion(
          lastMsgLocalId: Value(null),
          lastMsgRemoteId: Value(null),
          lastMsgType: Value(null),
          lastMsgPreview: Value(null),
          lastMsgTimeMs: Value(null),
          lastMsgSenderUid: Value(null),
          unreadCount: Value(0),
          unreadGiftCount: Value(0),
          extraJson: Value(null),
        ),
      );
    });
  }

  /// 读取指定会话的同步状态。
  Future<SyncStateTableData?> getSyncState(String contactId) {
    return (_db.select(_db.syncStateTable)
          ..where((tbl) => tbl.contactId.equals(contactId))
          ..limit(1))
        .getSingleOrNull();
  }

  /// 更新或写入同步状态。
  Future<void> upsertSyncState(SyncStateTableCompanion state) {
    return _db.into(_db.syncStateTable).insertOnConflictUpdate(state);
  }

  /// 删除同步状态。
  Future<int> deleteSyncState(String contactId) {
    return (_db.delete(
      _db.syncStateTable,
    )..where((tbl) => tbl.contactId.equals(contactId))).go();
  }

  /// 新增补偿任务。
  Future<int> insertPendingOperation(PendingOperationTableCompanion op) {
    return _db.into(_db.pendingOperationTable).insert(op);
  }

  /// 获取到期需要执行的补偿任务。
  Future<List<PendingOperationTableData>> loadDuePendingOperations(int now) {
    final query = (_db.select(_db.pendingOperationTable)
      ..where(
        (tbl) =>
            tbl.nextRetryAt.isNull() |
            tbl.nextRetryAt.isSmallerOrEqualValue(now),
      )
      ..orderBy([
        (tbl) =>
            OrderingTerm(expression: tbl.nextRetryAt, mode: OrderingMode.asc),
        (tbl) => OrderingTerm(expression: tbl.id, mode: OrderingMode.asc),
      ]));
    return query.get();
  }

  /// 更新补偿任务状态。
  Future<int> updatePendingOperation(
    int id,
    PendingOperationTableCompanion changes,
  ) {
    return (_db.update(
      _db.pendingOperationTable,
    )..where((tbl) => tbl.id.equals(id))).write(changes);
  }

  /// 删除补偿任务。
  Future<int> deletePendingOperation(int id) {
    return (_db.delete(
      _db.pendingOperationTable,
    )..where((tbl) => tbl.id.equals(id))).go();
  }

  /// 清空全部 IM 本地数据。
  Future<void> clearAll() async {
    await _db.transaction(() async {
      await _db.delete(_db.messageTable).go();
      await _db.delete(_db.pendingOperationTable).go();
      await _db.delete(_db.syncStateTable).go();
      await _db.delete(_db.conversationTable).go();
    });
  }
}
