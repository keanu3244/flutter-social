import 'package:get/get.dart';
import '../../core/logger/app_logger.dart';
import '../../core/http/request/anchor.dart';
import '../../data/models/anchor_models.dart';

class HomeLogic extends GetxController {
  final RxInt counter = 0.obs;
  final RxBool loading = false.obs;
  final RxList<AnchorItem> anchors = <AnchorItem>[].obs;
  final RxInt selectedTabIndex = 0.obs;

  void increment() => counter.value++;

  void onTabSelected(int index) {
    if (index == selectedTabIndex.value) return;
    selectedTabIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    // 首次进入尝试拉取推荐列表
    fetchRecommendList(page: 0);
  }

  Future<void> fetchRecommendList({required int page, int? area}) async {
    if (loading.value) return;
    try {
      loading.value = true;
      final data = await AnchorRequest.getRecommendList(page: page, area: area);
      anchors.assignAll(data.list);
      appLogger.d('推荐列表拉取成功, 数量: \\${data.list.length}');
    } catch (e) {
      appLogger.e('推荐列表拉取失败: $e');
      rethrow;
    } finally {
      loading.value = false;
    }
  }
}
