import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../constants/app_colors.dart';
import '../../../../i18n/index.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import '../../../../widgets/app_image.dart';
import '../../../../widgets/keep_alive_wrapper.dart';
import 'call_tab/call_tab_view.dart';
import 'widgets/conversation_list_view.dart';

/// 消息 Tab 页面
///
/// 页面包含两个子 Tab：
/// - Message：会话列表
/// - Call：通话记录
class MessageTabView extends StatefulWidget {
  const MessageTabView({super.key});

  @override
  State<MessageTabView> createState() => _MessageTabViewState();
}

class _MessageTabViewState extends State<MessageTabView>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final double screenWidth = MediaQuery.of(context).size.width;
    final double headerHeight = screenWidth * (801 / 1501);

    return Stack(
      children: [
        // 底色
        Container(color: Colors.white),
        // 顶部背景图
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SizedBox(
            width: double.infinity,
            height: headerHeight,
            child: AppImage.asset(
              name: Assets.images.headBg.path,
              fit: BoxFit.cover,
              width: double.infinity,
              height: headerHeight,
            ),
          ),
        ),
        // 前景内容
        Scaffold(
          appBar: AppBar(
            centerTitle: false,
            title: _buildTabBar(),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            titleSpacing: 24.w,
          ),
          backgroundColor: Colors.transparent,
          body: TabBarView(
            controller: _tabController,
            children: const [
              KeepAliveWrapper(child: ConversationListView()),
              KeepAliveWrapper(child: CallTabView()),
            ],
          ),
        ),
      ],
    );
  }

  /// 构建 Tab 栏
  Widget _buildTabBar() {
    return AnimatedBuilder(
      animation: _tabController,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTabItem(
              label: TranslationKeys.callTabMessage.tr,
              index: 0,
            ),
            SizedBox(width: 20.w),
            _buildTabItem(
              label: TranslationKeys.callTabCall.tr,
              index: 1,
            ),
          ],
        );
      },
    );
  }

  /// 构建单个 Tab 项
  Widget _buildTabItem({
    required String label,
    required int index,
  }) {
    final bool isSelected = _tabController.index == index;

    return GestureDetector(
      onTap: () {
        _tabController.animateTo(index);
      },
      child: Text(
        label,
        style: TextStyle(
          fontSize: isSelected ? 20.sp : 18.sp,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          color: isSelected
              ? AppColor.textColorText10.color
              : AppColor.textColorText7.color,
        ),
      ),
    );
  }
}
