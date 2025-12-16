import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../data/models/link_models.dart' show CallFrom;
import '../video_tab_logic.dart';
import 'anchor_list_logic.dart';
import 'widgets/anchor_card.dart';
import 'widgets/anchor_card_skeleton.dart';

/// 主播列表视图
///
/// 独立的列表组件，支持下拉刷新和上拉加载，可复用于多个 Tab。
/// 通过 [area]、[tabLabel]、[callFrom] 参数配置不同分区的埋点数据。
class AnchorListView extends StatefulWidget {
  const AnchorListView({
    super.key,
    required this.area,
    required this.tabLabel,
    required this.callFrom,
    this.tabIndex = 0,
    this.videoTabLogic,
  });

  /// 分区标识（0=全部，1=亚洲，2=英语等）
  final int area;

  /// Tab 标签名称（用于埋点）
  final String tabLabel;

  /// 呼叫来源标识（用于埋点和通话）
  final CallFrom callFrom;

  /// 当前 Tab 在父容器中的索引（用于判断激活状态）
  final int tabIndex;

  /// VideoTabLogic 实例（可选，用于监听分区 Tab 切换）
  final VideoTabLogic? videoTabLogic;

  @override
  State<AnchorListView> createState() => _AnchorListViewState();
}

class _AnchorListViewState extends State<AnchorListView> {
  late final AnchorListLogic _logic;
  late final String _tag;

  @override
  void initState() {
    super.initState();
    _tag = 'anchor_list_${widget.area}_${widget.tabIndex}';
    _logic = Get.put(
      AnchorListLogic(
        area: widget.area,
        callFrom: widget.callFrom,
        tabIndex: widget.tabIndex,
        videoTabLogic: widget.videoTabLogic,
      ),
      tag: _tag,
    );
  }

  @override
  void dispose() {
    Get.delete<AnchorListLogic>(tag: _tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: _handleScrollNotification,
      child: EasyRefresh(
        onRefresh: _logic.loadData,
        onLoad: _logic.canLoadMore ? _logic.loadMore : null,
        child: Obx(() => _buildContent()),
      ),
    );
  }

  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification is ScrollStartNotification) {
      _logic.setScrolling(true);
    } else if (notification is ScrollEndNotification) {
      _logic.setScrolling(false);
    }
    return false;
  }

  Widget _buildContent() {
    // 首屏加载显示骨架屏
    if (_logic.loadingFirstPage.value) {
      return const _SkeletonContent();
    }

    // 空数据状态
    if (_logic.anchors.isEmpty) {
      return const _EmptyContent();
    }

    // 正常列表
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 332 / 458,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = _logic.anchors[index];
                return AnchorCardWrapper(
                  key: ValueKey('anchor_${item.uid}'),
                  item: item,
                  logic: _logic,
                  index: index,
                  config: AnchorCardConfig(
                    area: widget.area,
                    tabLabel: widget.tabLabel,
                    callFrom: widget.callFrom,
                  ),
                );
              },
              childCount: _logic.anchors.length,
              addAutomaticKeepAlives: false,
              addRepaintBoundaries: true,
              addSemanticIndexes: false,
            ),
          ),
        ),
        // 底部安全区
        SliverToBoxAdapter(
          child: SizedBox(height: MediaQuery.of(context).padding.bottom + 16.h),
        ),
      ],
    );
  }
}

/// 骨架屏内容
class _SkeletonContent extends StatelessWidget {
  const _SkeletonContent();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const NeverScrollableScrollPhysics(),
      slivers: const [
        SliverAnchorSkeletonGrid(itemCount: 6),
      ],
    );
  }
}

/// 空数据状态
class _EmptyContent extends StatelessWidget {
  const _EmptyContent();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.only(top: 100.h),
        child: Text(
          'No data',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }
}
