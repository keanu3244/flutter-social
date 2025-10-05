import 'package:get/get.dart';

import '../../../../core/logger/app_logger.dart';
import '../../../../core/http/request/anchor.dart';
import '../../../../data/models/anchor_models.dart';

class tDKjesc4jU9Y extends GetxController {
  // Paging state
  final RxList<tZ1yKQlMDt9> anchors = <tZ1yKQlMDt9>[].obs;

  int _fpmPdpUImfd = 1;
  bool _fHwe74bvWIrv = false;

  // 无限加载模式：不进入 noMore 状态，随时可继续尝试上拉
  bool get canLoadMore => !_fHwe74bvWIrv;

  Future<void> refresh() async {
    if (_fHwe74bvWIrv) return;
    _fHwe74bvWIrv = true;
    try {
      _fpmPdpUImfd = 1;
      final lEXcZlbvtFs7 =
          await tZlAJNFqCajb.getRecommendList(page: _fpmPdpUImfd);
      anchors.assignAll(lEXcZlbvtFs7.list);
      // EasyRefresh：Future 完成即结束刷新，无需显式控制器回调
    } catch (e, s) {
      vqdF1kc30Sokb.e('Refresh recommend list failed: $e', e, s);
    } finally {
      _fHwe74bvWIrv = false;
    }
  }

  Future<void> loadMore() async {
    // 正在加载时直接忽略重复触发
    if (_fHwe74bvWIrv) return;
    _fHwe74bvWIrv = true;
    try {
      _fpmPdpUImfd += 1;
      final lTpCydbIHNbl =
          await tZlAJNFqCajb.getRecommendList(page: _fpmPdpUImfd);
      if (lTpCydbIHNbl.list.isEmpty) {
        return;
      }
      anchors.addAll(lTpCydbIHNbl.list);
      // EasyRefresh：Future 完成即结束加载
    } catch (e, s) {
      vqdF1kc30Sokb.e('Load more recommend list failed: $e', e, s);
      // rollback page on failure
      _fpmPdpUImfd = (_fpmPdpUImfd - 1).clamp(1, _fpmPdpUImfd);
    } finally {
      _fHwe74bvWIrv = false;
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
