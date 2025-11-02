import 'dart:async';

import 'package:get/get.dart';

import '../../../../core/logger/app_logger.dart';
import '../../../../core/http/request/anchor.dart';
import '../../../../core/http/request/online_status.dart';
import '../../../../data/models/anchor_models.dart';

/// 视频 Tab 主播列表逻辑：
/// 1. 负责推荐主播分页加载；
/// 2. 维护当前屏幕可见主播 UID；
/// 3. 定时请求在线状态并更新列表展示。
class VideoTabLogic extends GetxController {
  /// GetX 列表数据源，UI 通过 RxList 变更自动刷新
  final RxList<AnchorItem> anchors = <AnchorItem>[].obs;

  int _page = 1; // 当前分页页码（后端从 1 开始）
  bool _loading = false; // 请求状态标记，避免重复触发
  Timer? _onlineStatusTimer; // 30 秒轮询定时器
  bool _refreshingOnlineStatus = false; // 在线状态请求中的状态标记
  final Set<int> _visibleAnchorUids = <int>{}; // 当前屏幕可见主播 UID 集合

  // 无限加载模式：不进入 noMore 状态，随时可继续尝试上拉（EasyRefresh 使用）
  bool get canLoadMore => !_loading;

  /// 下拉刷新：重置分页并拉取第一页
  Future<void> loadData() => _loadAnchors(reset: true);

  /// 上拉加载：拉取下一页追加到列表
  Future<void> loadMore() => _loadAnchors(reset: false);

  /// 统一加载列表数据（刷新/分页）
  Future<void> _loadAnchors({required bool reset}) async {
    if (_loading) return;
    _loading = true;
    final int originPage = _page;
    final int requestPage = reset ? 1 : originPage + 1;
    try {
      final data = await AnchorRequest.getRecommendList(page: requestPage);
      if (!reset && data.list.isEmpty) return;
      if (reset) {
        _page = 1;
        anchors.assignAll(data.list);
      } else {
        _page = requestPage;
        anchors.addAll(data.list);
      }
      _cleanVisibleUids(); // 列表内容更新后剔除已不存在的可见 UID
    } catch (e, s) {
      _page = originPage;
      final action = reset
          ? 'Refresh recommend list'
          : 'Load more recommend list';
      appLogger.e('$action failed: $e', e, s);
    } finally {
      _loading = false;
    }
  }

  /// 仅对当前屏幕可见主播刷新在线状态
  Future<void> _refreshOnlineStatus() async {
    if (_refreshingOnlineStatus) return;
    final List<int> uids = _visibleAnchorUids.where((uid) => uid > 0).toList();
    if (uids.isEmpty) return;
    _refreshingOnlineStatus = true;
    try {
      final statusList = await OnlineStatusRequest.getStatus(uids: uids);
      if (statusList.isEmpty) return;
      final Map<int, StatusClientShow?> statusMap = {
        for (final item in statusList) item.uid: item.clientShow,
      };
      bool updated = false;
      final List<AnchorItem> nextAnchors = anchors.map((anchor) {
        final int uid = anchor.uid.toInt();
        final StatusClientShow? newShow = statusMap[uid];
        if (newShow == null || _isSameClientShow(anchor.clientShow, newShow)) {
          return anchor;
        }
        updated = true;
        return _buildAnchorWithClientShow(anchor, newShow);
      }).toList();
      if (updated) {
        anchors.assignAll(nextAnchors);
      }
    } catch (e, s) {
      appLogger.e('Refresh online status failed: $e', e, s);
    } finally {
      _refreshingOnlineStatus = false;
    }
  }

  /// 启动在线状态轮询定时器，每 30 秒刷新一次
  void _startOnlineStatusTimer() {
    // 初始化与页面恢复时均重置定时器，保证只有一个实例在跑
    _onlineStatusTimer?.cancel();
    _onlineStatusTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _refreshOnlineStatus();
    });
  }

  /// 停止在线状态轮询定时器
  void _stopOnlineStatusTimer() {
    _onlineStatusTimer?.cancel();
    _onlineStatusTimer = null;
  }

  /// 更新可见锚点 UID，避免对整列表发起在线状态请求
  /// 子项通过生命周期回调调用，维护当前可见主播 UID 集合；状态刷新仍由定时器驱动
  void updateAnchorVisibility(int uid, bool visible) {
    if (uid <= 0 || isClosed) return;
    if (visible) {
      _visibleAnchorUids.add(uid);
    } else {
      _visibleAnchorUids.remove(uid);
    }
  }

  /// 移除已不在列表中的 UID，防止刷新时访问到旧数据
  void _cleanVisibleUids() {
    if (_visibleAnchorUids.isEmpty) return;
    _visibleAnchorUids.retainAll(
      anchors.map((item) => item.uid.toInt()).where((uid) => uid > 0),
    );
  }

  /// 判断两个客户端展示状态是否等价，避免无意义的列表重建
  bool _isSameClientShow(StatusClientShow? a, StatusClientShow? b) {
    if (a == null && b == null) return true;
    if (a == null || b == null) return false;
    return a.isCallable == b.isCallable &&
        a.showText == b.showText &&
        a.showTextColor == b.showTextColor &&
        a.status == b.status &&
        a.statusBgColor == b.statusBgColor &&
        a.statusColor == b.statusColor;
  }

  /// 复制 AnchorItem 并替换在线状态字段（模型为不可变结构）
  AnchorItem _buildAnchorWithClientShow(
    AnchorItem anchor,
    StatusClientShow? clientShow,
  ) {
    final data = Map<String, dynamic>.from(anchor.toJson());
    data['client_show'] = clientShow?.toJson();
    return AnchorItem.fromJson(data);
  }

  @override
  void onInit() {
    super.onInit();
    loadData();
    _startOnlineStatusTimer();
  }

  @override
  void onClose() {
    _stopOnlineStatusTimer();
    super.onClose();
  }
}
