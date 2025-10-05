import 'package:get/get.dart';

import '../../../../core/logger/app_logger.dart';
import '../../../../core/http/request/anchor.dart';
import '../../../../data/models/anchor_models.dart';

class tB9wt4bYLt2i extends GetxController {
  // Paging state
  final RxList<tVvxuhbJkv2z> anchors = <tVvxuhbJkv2z>[].obs;

  int _fM70v9e88Ly = 1;
  bool _fylaXVbxpDME = false;

  // 无限加载模式：不进入 noMore 状态，随时可继续尝试上拉
  bool get canLoadMore => !_fylaXVbxpDME;

  Future<void> refresh() async {
    if (_fylaXVbxpDME) return;
    _fylaXVbxpDME = true;
    try {
      _fM70v9e88Ly = 1;
      final lztWZpbzYCRZ =
          await t0k447RYbn3.getRecommendList(page: _fM70v9e88Ly);
      anchors.assignAll(lztWZpbzYCRZ.list);
      // EasyRefresh：Future 完成即结束刷新，无需显式控制器回调
    } catch (e, s) {
      vnjXehcyxKuH.e('Refresh recommend list failed: $e', e, s);
    } finally {
      _fylaXVbxpDME = false;
    }
  }

  Future<void> loadMore() async {
    // 正在加载时直接忽略重复触发
    if (_fylaXVbxpDME) return;
    _fylaXVbxpDME = true;
    try {
      _fM70v9e88Ly += 1;
      final lnua7r32lkh =
          await t0k447RYbn3.getRecommendList(page: _fM70v9e88Ly);
      if (lnua7r32lkh.list.isEmpty) {
        return;
      }
      anchors.addAll(lnua7r32lkh.list);
      // EasyRefresh：Future 完成即结束加载
    } catch (e, s) {
      vnjXehcyxKuH.e('Load more recommend list failed: $e', e, s);
      // rollback page on failure
      _fM70v9e88Ly = (_fM70v9e88Ly - 1).clamp(1, _fM70v9e88Ly);
    } finally {
      _fylaXVbxpDME = false;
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
