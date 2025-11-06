import 'dart:async';

import 'package:get/get.dart';

import 'app_database.dart';

/// AppDatabase 的生命周期托管服务，负责在释放时关闭数据库连接。
class AppDatabaseService extends GetxService {
  AppDatabaseService();

  late final AppDatabase _database = AppDatabase();

  AppDatabase get database => _database;

  Future<void> closeDatabase() => _database.close();

  @override
  void onClose() {
    unawaited(_database.close());
    super.onClose();
  }
}
