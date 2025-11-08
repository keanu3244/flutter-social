import 'package:drift/drift.dart';

import 'app_database.dart';
import '../../models/user_models.dart' as um;

/// 用户资料本地数据源（Drift）。
class UserProfileLocalDataSource {
  const UserProfileLocalDataSource(this.db);

  final AppDatabase db;

  Future<UserProfileCacheTableData?> getByUid(int uid) async {
    return await (db.select(
      db.userProfileCacheTable,
    )..where((tbl) => tbl.uid.equals(uid))).getSingleOrNull();
  }

  Future<void> upsertTyped({
    required int uid,
    um.UserInfo? user,
    List<um.UserAlbum>? albums,
    int? updatedAt,
  }) async {
    final companion = UserProfileCacheTableCompanion(
      uid: Value(uid),
      userJson: user != null ? Value(user) : const Value.absent(),
      albumsJson: albums != null ? Value(albums) : const Value.absent(),
      updatedAt: Value(updatedAt ?? DateTime.now().millisecondsSinceEpoch),
    );
    await db.into(db.userProfileCacheTable).insertOnConflictUpdate(companion);
  }

  Future<void> delete(int uid) async {
    await (db.delete(
      db.userProfileCacheTable,
    )..where((tbl) => tbl.uid.equals(uid))).go();
  }

  /// 仅保留最近 [maxCount] 条，按 updatedAt 降序；其余删除。
  Future<void> pruneExcess({int maxCount = 500}) async {
    // 统计总数
    final countExp = db.userProfileCacheTable.uid.count();
    final countRow = await (db.selectOnly(
      db.userProfileCacheTable,
    )..addColumns([countExp])).getSingle();
    final int total = countRow.read(countExp) ?? 0;
    if (total <= maxCount) return;

    final int toDelete = total - maxCount;
    // 找到最旧的 toDelete 条的 uid
    final rows =
        await (db.selectOnly(db.userProfileCacheTable)
              ..addColumns([db.userProfileCacheTable.uid])
              ..orderBy([
                OrderingTerm(
                  expression: db.userProfileCacheTable.updatedAt,
                  mode: OrderingMode.asc,
                ),
              ])
              ..limit(toDelete))
            .get();
    final uids = rows
        .map((r) => r.read(db.userProfileCacheTable.uid))
        .whereType<int>()
        .toList();
    if (uids.isEmpty) return;
    // 批量删除，避免 in(...) 参数过长
    const int chunk = 200;
    for (int i = 0; i < uids.length; i += chunk) {
      final part = uids.sublist(
        i,
        i + (i + chunk > uids.length ? uids.length - i : chunk),
      );
      await (db.delete(
        db.userProfileCacheTable,
      )..where((tbl) => tbl.uid.isIn(part))).go();
    }
  }
}
