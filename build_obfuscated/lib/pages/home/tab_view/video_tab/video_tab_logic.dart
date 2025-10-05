import 'package:get/get.dart';

import '../../../../core/logger/app_logger.dart';
import '../../../../core/http/request/anchor.dart';
import '../../../../data/models/anchor_models.dart';

class tX0HBVbA3Q3o extends GetxController {
  // Paging state
  final RxList<tOc2WonT5a1> anchors = <tOc2WonT5a1>[].obs;

  int _fceWGfb5htH = 1;
  bool _fxSH2acDGuEt = false;

  // 无限加载模式：不进入 noMore 状态，随时可继续尝试上拉
  bool get canLoadMore => !_fxSH2acDGuEt;

  Future<void> refresh() async {
    if (_fxSH2acDGuEt) return;
    _fxSH2acDGuEt = true;
    try {
      _fceWGfb5htH = 1;
      final l3jQBwbVzfTab =
          await trejzLHrgYab.getRecommendList(page: _fceWGfb5htH);
      anchors.assignAll(l3jQBwbVzfTab.list);
      // EasyRefresh：Future 完成即结束刷新，无需显式控制器回调
    } catch (e, s) {
      vSHuVqccsSzm.e('Refresh recommend list failed: $e', e, s);
    } finally {
      _fxSH2acDGuEt = false;
    }
  }

  Future<void> loadMore() async {
    // 正在加载时直接忽略重复触发
    if (_fxSH2acDGuEt) return;
    _fxSH2acDGuEt = true;
    try {
      _fceWGfb5htH += 1;
      final lE2QZjbVpsib =
          await trejzLHrgYab.getRecommendList(page: _fceWGfb5htH);
      if (lE2QZjbVpsib.list.isEmpty) {
        return;
      }
      anchors.addAll(lE2QZjbVpsib.list);
      // EasyRefresh：Future 完成即结束加载
    } catch (e, s) {
      vSHuVqccsSzm.e('Load more recommend list failed: $e', e, s);
      // rollback page on failure
      _fceWGfb5htH = (_fceWGfb5htH - 1).clamp(1, _fceWGfb5htH);
    } finally {
      _fxSH2acDGuEt = false;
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
