import 'package:get/get.dart';

import '../../../../core/logger/app_logger.dart';
import '../../../../core/http/request/anchor.dart';
import '../../../../data/models/anchor_models.dart';

class tUfWtnbkw94b extends GetxController {
  // Paging state
  final RxList<tW7PAkwH6UD> anchors = <tW7PAkwH6UD>[].obs;

  int _fAHNpPT6vhE = 1;
  bool _fuD8xMb7pTK7 = false;

  // 无限加载模式：不进入 noMore 状态，随时可继续尝试上拉
  bool get canLoadMore => !_fuD8xMb7pTK7;

  Future<void> refresh() async {
    if (_fuD8xMb7pTK7) return;
    _fuD8xMb7pTK7 = true;
    try {
      _fAHNpPT6vhE = 1;
      final lHRReTbKcLQd =
          await t87sfPZsuZA.getRecommendList(page: _fAHNpPT6vhE);
      anchors.assignAll(lHRReTbKcLQd.list);
      // EasyRefresh：Future 完成即结束刷新，无需显式控制器回调
    } catch (e, s) {
      vQN4V4bC0alI.e('Refresh recommend list failed: $e', e, s);
    } finally {
      _fuD8xMb7pTK7 = false;
    }
  }

  Future<void> loadMore() async {
    // 正在加载时直接忽略重复触发
    if (_fuD8xMb7pTK7) return;
    _fuD8xMb7pTK7 = true;
    try {
      _fAHNpPT6vhE += 1;
      final lbz3flfRnNZ =
          await t87sfPZsuZA.getRecommendList(page: _fAHNpPT6vhE);
      if (lbz3flfRnNZ.list.isEmpty) {
        return;
      }
      anchors.addAll(lbz3flfRnNZ.list);
      // EasyRefresh：Future 完成即结束加载
    } catch (e, s) {
      vQN4V4bC0alI.e('Load more recommend list failed: $e', e, s);
      // rollback page on failure
      _fAHNpPT6vhE = (_fAHNpPT6vhE - 1).clamp(1, _fAHNpPT6vhE);
    } finally {
      _fuD8xMb7pTK7 = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    // 延迟执行初始刷新，确保UI已经构建完成
    Future.delayed(const Duration(milliseconds: 100), () {
      if (!isClosed) {
        refresh();
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
  }
}
