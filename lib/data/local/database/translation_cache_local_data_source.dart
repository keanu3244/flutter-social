import 'package:drift/drift.dart' as drift;
import 'app_database.dart';

/// 通话公屏文本翻译缓存（Drift 本地持久化）
class TranslationCacheLocalDataSource {
  TranslationCacheLocalDataSource(this._db, {this.maxEntries = 1000});

  final AppDatabase _db;
  final int maxEntries;

  /// 读取缓存（命中返回译文，否则返回 null）
  Future<String?> getTranslation({
    required String lang,
    required String text,
  }) async {
    final query = (_db.select(_db.textTranslationCacheTable)
      ..where((tbl) => tbl.lang.equals(lang) & tbl.sourceText.equals(text))
      ..limit(1));
    final row = await query.getSingleOrNull();
    return row?.translation;
  }

  /// 写入/更新缓存；同时维护一个基于 updatedAt 的容量上限
  Future<void> putTranslation({
    required String lang,
    required String text,
    required String translation,
  }) async {
    final int now = DateTime.now().millisecondsSinceEpoch;
    await _db
        .into(_db.textTranslationCacheTable)
        .insertOnConflictUpdate(
          TextTranslationCacheTableCompanion(
            lang: drift.Value(lang),
            sourceText: drift.Value(text),
            translation: drift.Value(translation),
            createdAt: drift.Value(now),
            updatedAt: drift.Value(now),
          ),
        );
    await _pruneIfNeeded();
  }

  Future<void> _pruneIfNeeded() async {
    if (maxEntries <= 0) return;
    final countRow = await (_db.customSelect(
      'SELECT COUNT(*) AS c FROM text_translation_cache_table',
      readsFrom: {_db.textTranslationCacheTable},
    )).getSingle();
    final int total = countRow.data['c'] as int? ?? 0;
    if (total <= maxEntries) return;
    final int needDelete = total - maxEntries;
    // 删除最旧的 needDelete 条
    final oldest =
        await (_db.select(_db.textTranslationCacheTable)
              ..orderBy([
                (t) => drift.OrderingTerm(
                  expression: t.updatedAt,
                  mode: drift.OrderingMode.asc,
                ),
              ])
              ..limit(needDelete))
            .get();
    if (oldest.isEmpty) return;
    await _db.batch((b) {
      for (final row in oldest) {
        b.deleteWhere(
          _db.textTranslationCacheTable,
          (tbl) =>
              tbl.lang.equals(row.lang) & tbl.sourceText.equals(row.sourceText),
        );
      }
    });
  }
}
