import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import 'dart:convert';
import '../../models/user_models.dart' as um;

// ignore_for_file: use_super_parameters

part 'app_database.g.dart';

// 类型转换器
class _UserInfoConverter extends TypeConverter<um.UserInfo, String> {
  const _UserInfoConverter();
  @override
  um.UserInfo fromSql(String fromDb) {
    final Map<String, dynamic> map = jsonDecode(fromDb) as Map<String, dynamic>;
    return um.UserInfo.fromJson(map);
  }

  @override
  String toSql(um.UserInfo value) => jsonEncode(value.toJson());
}

class _AlbumListConverter extends TypeConverter<List<um.UserAlbum>, String> {
  const _AlbumListConverter();
  @override
  List<um.UserAlbum> fromSql(String fromDb) {
    final List<dynamic> list = jsonDecode(fromDb) as List<dynamic>;
    return list
        .whereType<Map<String, dynamic>>()
        .map((e) => um.UserAlbum.fromJson(e))
        .toList();
  }

  @override
  String toSql(List<um.UserAlbum> value) =>
      jsonEncode(value.map((e) => e.toJson()).toList());
}

// 由于表定义需要模型类型，已在顶部导入

/// 对话表，负责缓存服务器下发的会话摘要与本地扩展字段。
class ConversationTable extends Table {
  TextColumn get contactId => text()();

  IntColumn get peerUid => integer().nullable()();

  TextColumn get peerName => text().nullable()();

  TextColumn get peerAvatar => text().nullable()();

  IntColumn get contactType => integer().nullable()();

  IntColumn get contactBusType => integer().withDefault(const Constant(0))();

  IntColumn get remoteContactId => integer().nullable()();

  TextColumn get lastMsgLocalId => text().nullable()();

  IntColumn get lastMsgRemoteId => integer().nullable()();

  IntColumn get lastMsgType => integer().nullable()();

  TextColumn get lastMsgPreview => text().nullable()();

  IntColumn get lastMsgTimeMs => integer().nullable()();

  IntColumn get lastMsgSenderUid => integer().nullable()();

  IntColumn get unreadCount => integer().withDefault(const Constant(0))();

  IntColumn get unreadGiftCount => integer().withDefault(const Constant(0))();

  BoolColumn get isOfficial => boolean().withDefault(const Constant(false))();

  IntColumn get versionId => integer().nullable()();

  IntColumn get remoteSyncAt => integer().nullable()();

  IntColumn get localUpdatedAt => integer().withDefault(const Constant(0))();

  TextColumn get draftText => text().nullable()();

  TextColumn get extraJson => text().nullable()();

  BoolColumn get muteFlag => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {contactId};
}

/// 用户资料本地缓存表：以 uid 作为主键，存储完整 JSON 以便无损回显。
class UserProfileCacheTable extends Table {
  /// 目标用户 uid
  IntColumn get uid => integer()();

  /// 用户信息 JSON（与后端字段完全一致）
  TextColumn get userJson => text()
      .withDefault(const Constant('{}'))
      .map(const _UserInfoConverter())();

  /// 相册 JSON 数组
  TextColumn get albumsJson => text()
      .withDefault(const Constant('[]'))
      .map(const _AlbumListConverter())();

  /// 最近一次写入时间（ms）
  IntColumn get updatedAt => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {uid};
}

/// 消息表：以自增主键存储所有历史消息，并维护本地状态。
class MessageTable extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get contactId => text()();

  TextColumn get localId => text().nullable()();

  IntColumn get msgId => integer().nullable()();

  IntColumn get senderUid => integer().nullable()();

  IntColumn get receiverUid => integer().nullable()();

  IntColumn get msgType => integer().nullable()();

  IntColumn get status => integer().withDefault(const Constant(0))();

  IntColumn get sequence => integer().nullable()();

  IntColumn get createTimeMs => integer().withDefault(const Constant(0))();

  IntColumn get updateTimeMs => integer().nullable()();

  BoolColumn get isRead => boolean().withDefault(const Constant(false))();

  TextColumn get richContentJson => text().withDefault(const Constant('{}'))();

  /// 缓存文本消息翻译结果，JSON Map：语言 -> 翻译文本。
  TextColumn get translationsJson => text().withDefault(const Constant('{}'))();

  TextColumn get attachmentLocalPath => text().nullable()();

  TextColumn get thumbLocalPath => text().nullable()();

  TextColumn get extraJson => text().nullable()();

  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {contactId, msgId},
    {contactId, localId},
  ];
}

/// 同步状态表：记录每个会话的游标与增量信息。
class SyncStateTable extends Table {
  TextColumn get contactId => text()();

  IntColumn get lastPullMsgSeq => integer().nullable()();

  IntColumn get lastPullTimeMs => integer().nullable()();

  BoolColumn get hasMoreRemote => boolean().withDefault(const Constant(true))();

  IntColumn get syncVersionId => integer().nullable()();

  IntColumn get lastAckMsgId => integer().nullable()();

  IntColumn get lastAckTimeMs => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {contactId};
}

/// 补偿任务表：缓存需要重试的远端操作。
class PendingOperationTable extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get opType => text()();

  TextColumn get contactId => text().nullable()();

  TextColumn get payloadJson => text().nullable()();

  IntColumn get retryCount => integer().withDefault(const Constant(0))();

  IntColumn get nextRetryAt => integer().nullable()();

  IntColumn get createdAt => integer().withDefault(const Constant(0))();

  TextColumn get lastError => text().nullable()();
}

/// 通话公屏文本翻译持久化缓存表：以 (lang, text) 作为复合主键
class TextTranslationCacheTable extends Table {
  /// 目标语言（小写简码，例如 en / zh / ar）
  TextColumn get lang => text()();

  /// 原文
  TextColumn get sourceText => text()();

  /// 翻译结果
  TextColumn get translation => text()();

  /// 创建时间（ms）
  IntColumn get createdAt => integer().withDefault(const Constant(0))();

  /// 最近一次写入时间（ms）
  IntColumn get updatedAt => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {lang, sourceText};
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final Directory appDir = await getApplicationDocumentsDirectory();
    final String dbDirPath = p.join(appDir.path, 'im');
    final Directory dbDir = Directory(dbDirPath);
    if (!await dbDir.exists()) {
      await dbDir.create(recursive: true);
    }
    final File dbFile = File(p.join(dbDir.path, 'im_cache.sqlite'));
    return NativeDatabase.createInBackground(dbFile);
  });
}

@DriftDatabase(
  tables: [
    ConversationTable,
    MessageTable,
    SyncStateTable,
    PendingOperationTable,
    UserProfileCacheTable,
    TextTranslationCacheTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase({QueryExecutor? executor}) : super(executor ?? _openConnection());

  /// 方便测试时传入内存数据库。
  AppDatabase.forTesting(QueryExecutor executor) : super(executor);

  @override
  /// 数据库 Schema 版本：
  /// v5 新增：为 message_table 添加联合索引
  ///   idx_message_contact_time_desc(contact_id, create_time_ms DESC, id DESC)
  /// 用于加速最近窗口订阅（watchRecentMessages）的倒序 + limit 查询。
  /// v6 新增：通话公屏文本翻译缓存表 text_translation_cache_table
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      // v5: 建立用于最近窗口查询的联合索引
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_message_contact_time_desc '
        'ON message_table (contact_id, create_time_ms DESC, id DESC);',
      );
      // v6: 为翻译缓存添加按更新时间的索引，便于淘汰最旧记录
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_ttc_updated_at '
        'ON text_translation_cache_table (updated_at ASC);',
      );
    },
    onUpgrade: (Migrator m, int from, int to) async {
      if (from < 2) {
        await m.addColumn(conversationTable, conversationTable.contactBusType);
      }
      if (from < 3) {
        await m.addColumn(messageTable, messageTable.translationsJson);
      }
      if (from < 4) {
        await m.createTable(userProfileCacheTable);
      }
      if (from < 5) {
        // v5: 为 message 表建立联合索引以优化 (contact_id, create_time_ms DESC, id DESC) 查询
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_message_contact_time_desc '
          'ON message_table (contact_id, create_time_ms DESC, id DESC);',
        );
      }
      if (from < 6) {
        await m.createTable(textTranslationCacheTable);
        await customStatement(
          'CREATE INDEX IF NOT EXISTS idx_ttc_updated_at '
          'ON text_translation_cache_table (updated_at ASC);',
        );
      }
    },
  );

  /// 生成本地消息 UUID，统一放在数据库层避免 UI 依赖。
  String generateLocalMessageId() => const Uuid().v4();
}
