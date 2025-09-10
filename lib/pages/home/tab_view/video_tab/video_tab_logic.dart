import 'package:get/get.dart';

import '../../../../core/logger/app_logger.dart';
import '../../../../core/http/request/anchor.dart';
import '../../../../data/models/anchor_models.dart';

class VideoTabLogic extends GetxController {
  // Paging state
  final RxList<AnchorItem> anchors = <AnchorItem>[].obs;

  // Backend starts pages from 0
  int _page = 0;
  bool _loading = false;

  // 无限加载模式：不进入 noMore 状态，随时可继续尝试上拉
  bool get canLoadMore => !_loading;

  Future<void> refresh() async {
    if (_loading) return;
    _loading = true;
    try {
      _page = 0;
      final data = await AnchorRequest.getRecommendList(page: _page);
      anchors.assignAll(data.list);
      // EasyRefresh：Future 完成即结束刷新，无需显式控制器回调
    } catch (e, s) {
      appLogger.e('Refresh recommend list failed: $e', e, s);
    } finally {
      _loading = false;
    }
  }

  Future<void> loadMore() async {
    // 正在加载时直接忽略重复触发
    if (_loading) return;
    _loading = true;
    try {
      _page += 1;
      final data = await AnchorRequest.getRecommendList(page: _page);
      if (data.list.isEmpty) {
        return;
      }
      anchors.addAll(data.list);
      // EasyRefresh：Future 完成即结束加载
    } catch (e, s) {
      appLogger.e('Load more recommend list failed: $e', e, s);
      // rollback page on failure
      _page = (_page - 1).clamp(0, _page);
    } finally {
      _loading = false;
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
