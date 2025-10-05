import 'package:get/get.dart';

import '../../../../core/logger/app_logger.dart';
import '../../../../core/http/request/anchor.dart';
import '../../../../data/models/anchor_models.dart';

class tC72fybzDXUgb extends GetxController {
  // Paging state
  final RxList<tNUvzSoYewV> anchors = <tNUvzSoYewV>[].obs;

  int _f9xReXgchngb = 1;
  bool _f7kH1hcKNXPk = false;

  // 无限加载模式：不进入 noMore 状态，随时可继续尝试上拉
  bool get canLoadMore => !_f7kH1hcKNXPk;

  Future<void> refresh() async {
    if (_f7kH1hcKNXPk) return;
    _f7kH1hcKNXPk = true;
    try {
      _f9xReXgchngb = 1;
      final lZD7mnbPkkAM =
          await tkKZZbRp2Neb.getRecommendList(page: _f9xReXgchngb);
      anchors.assignAll(lZD7mnbPkkAM.list);
      // EasyRefresh：Future 完成即结束刷新，无需显式控制器回调
    } catch (e, s) {
      vv2M49bh76Ol.e('Refresh recommend list failed: $e', e, s);
    } finally {
      _f7kH1hcKNXPk = false;
    }
  }

  Future<void> loadMore() async {
    // 正在加载时直接忽略重复触发
    if (_f7kH1hcKNXPk) return;
    _f7kH1hcKNXPk = true;
    try {
      _f9xReXgchngb += 1;
      final leUgdYfSjmr =
          await tkKZZbRp2Neb.getRecommendList(page: _f9xReXgchngb);
      if (leUgdYfSjmr.list.isEmpty) {
        return;
      }
      anchors.addAll(leUgdYfSjmr.list);
      // EasyRefresh：Future 完成即结束加载
    } catch (e, s) {
      vv2M49bh76Ol.e('Load more recommend list failed: $e', e, s);
      // rollback page on failure
      _f9xReXgchngb = (_f9xReXgchngb - 1).clamp(1, _f9xReXgchngb);
    } finally {
      _f7kH1hcKNXPk = false;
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
