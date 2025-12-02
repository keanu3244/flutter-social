import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'call_record_list.dart';
import 'call_tab_logic.dart';
import 'close_friend_list.dart';

/// Call Tab 视图
///
/// 包含亲密好友列表和通话记录列表
class CallTabView extends StatefulWidget {
  const CallTabView({super.key});

  @override
  State<CallTabView> createState() => _CallTabViewState();
}

class _CallTabViewState extends State<CallTabView>
    with AutomaticKeepAliveClientMixin {
  late final CallTabLogic _logic;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    // 使用 tag 确保每个实例独立
    if (!Get.isRegistered<CallTabLogic>()) {
      Get.put(CallTabLogic());
    }
    _logic = Get.find<CallTabLogic>();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scrollbar(
      controller: _scrollController,
      child: EasyRefresh(
        onRefresh: () async {
          await _logic.refreshAll();
        },
        onLoad: () async {
          await _logic.loadCallRecords();
        },
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // 亲密好友列表
            SliverToBoxAdapter(
              child: const CloseFriendList(),
            ),
            // 通话记录标题
            SliverToBoxAdapter(
              child: const CallRecordListHeader(),
            ),
            SliverToBoxAdapter(
              child: SizedBox(height: 12.w),
            ),
            // 通话记录列表（懒加载）
            const CallRecordSliverList(),
            // 底部安全区域
            SliverToBoxAdapter(
              child: SizedBox(height: 20.w),
            ),
          ],
        ),
      ),
    );
  }
}
