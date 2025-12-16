import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../constants/app_colors.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../i18n/index.dart';
import '../../../../widgets/app_image.dart';
import '../../../../data/models/recommend_models.dart';
import '../../../../widgets/keep_alive_wrapper.dart';
import 'anchor_list/anchor_list.dart';
import 'video_tab_logic.dart';
import 'widgets/banner_carousel.dart';

/// 首页视频 Tab 页面
///
/// Tab 容器，管理多分区 Tab 切换，每个 Tab 对应独立的 AnchorListView。
/// Tab 配置从 `/api/v1/recommend/index/tag` 接口获取。
class VideoTabView extends StatefulWidget {
  const VideoTabView({super.key});

  /// VideoTabLogic 的固定 tag，供子组件查找
  static const String logicTag = 'video_tab_logic';

  @override
  State<VideoTabView> createState() => _VideoTabViewState();
}

class _VideoTabViewState extends State<VideoTabView> {
  late final VideoTabLogic _logic;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _logic = Get.put(VideoTabLogic(), tag: VideoTabView.logicTag);
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    Get.delete<VideoTabLogic>(tag: VideoTabView.logicTag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double headerHeight = screenWidth * (801 / 1501);

    return Stack(
      children: [
        // 底色
        Container(color: Colors.white),
        // 顶部背景图
        Positioned(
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
            title: Text(
              TranslationKeys.trending.tr,
              style: TextStyle(
                color: const Color(0xff333333),
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          backgroundColor: Colors.transparent,
          body: Obx(() {
            final bool loadingTabs = _logic.loadingTabs.value;
            final tabs = _logic.tabs;

            if (loadingTabs && tabs.isEmpty) {
              return const _TabLoadingPlaceholder();
            }

            if (tabs.isEmpty) {
              return const _EmptyPlaceholder();
            }

            return Column(
              children: [
                _buildTabBar(),
                Expanded(child: _buildTabContent()),
              ],
            );
          }),
        ),
      ],
    );
  }

  /// 构建 Tab 栏
  Widget _buildTabBar() {
    return Obx(() {
      final tabs = _logic.tabs;
      final currentIndex = _logic.currentTabIndex.value;

      return Container(
        height: 44.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: tabs.length,
          separatorBuilder: (_, _) => SizedBox(width: 24.w),
          itemBuilder: (context, index) {
            final isSelected = index == currentIndex;
            final config = tabs[index];
            return GestureDetector(
              onTap: () => _onTabTap(index),
              child: Container(
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      config.label,
                      style: TextStyle(
                        color: isSelected
                            ? const Color(0xFF333333)
                            : const Color(0xFF999999),
                        fontSize: isSelected ? 16.sp : 14.sp,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 3.h,
                      width: isSelected ? 20.w : 0,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColor.primaryColorPrimary.color
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(1.5.r),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }

  /// 构建 Tab 内容区域
  Widget _buildTabContent() {
    return Obx(() {
      final tabs = _logic.tabs;

      return PageView.builder(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        itemCount: tabs.length,
        itemBuilder: (context, index) {
          // 懒加载：仅已加载过的 Tab 才渲染内容
          if (!_logic.isTabLoaded(index)) {
            return const SizedBox.shrink();
          }

          final config = tabs[index];
          return KeepAliveWrapper(
            child: _TabContentPane(
              config: config,
              tabIndex: index,
              videoTabLogic: _logic,
            ),
          );
        },
      );
    });
  }

  void _onTabTap(int index) {
    _logic.switchTab(index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onPageChanged(int index) {
    _logic.switchTab(index);
  }
}

/// 单个 Tab 内容面板
class _TabContentPane extends StatefulWidget {
  const _TabContentPane({
    required this.config,
    required this.tabIndex,
    required this.videoTabLogic,
  });

  final HomeTabConfig config;
  final int tabIndex;
  final VideoTabLogic videoTabLogic;

  @override
  State<_TabContentPane> createState() => _TabContentPaneState();
}

class _TabContentPaneState extends State<_TabContentPane> {
  // 轮播交互期间禁用刷新/加载
  bool _disableRefreshAndLoad = false;

  @override
  Widget build(BuildContext context) {
    // area=0 时显示 Banner，其他 Tab 直接显示列表
    if (widget.config.area == 0) {
      return _buildWithBanner();
    }
    return AnchorListView(
      area: widget.config.area,
      tabLabel: widget.config.label,
      callFrom: widget.config.callFrom,
      tabIndex: widget.tabIndex,
      videoTabLogic: widget.videoTabLogic,
    );
  }

  Widget _buildWithBanner() {
    return Column(
      children: [
        // Banner 轮播图
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
          child: BannerCarousel(
            onInteractionStart: () => setState(() {
              _disableRefreshAndLoad = true;
            }),
            onInteractionEnd: () => setState(() {
              _disableRefreshAndLoad = false;
            }),
          ),
        ),
        // 主播列表
        Expanded(
          child: IgnorePointer(
            ignoring: _disableRefreshAndLoad,
            child: AnchorListView(
              area: widget.config.area,
              tabLabel: widget.config.label,
              callFrom: widget.config.callFrom,
              tabIndex: widget.tabIndex,
              videoTabLogic: widget.videoTabLogic,
            ),
          ),
        ),
      ],
    );
  }
}

/// Tab 加载占位符
class _TabLoadingPlaceholder extends StatelessWidget {
  const _TabLoadingPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Tab 栏骨架
        Container(
          height: 44.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            children: List.generate(
              3,
              (index) => Padding(
                padding: EdgeInsets.only(right: 24.w),
                child: Container(
                  width: 48.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDEDED),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 12.h),
        // 网格骨架
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.h,
                childAspectRatio: 332 / 458,
              ),
              itemCount: 6,
              itemBuilder: (_, _) => const AnchorCardSkeleton(),
            ),
          ),
        ),
      ],
    );
  }
}

/// 空状态占位符
class _EmptyPlaceholder extends StatelessWidget {
  const _EmptyPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.person_search_outlined, size: 48.r, color: Colors.black26),
          SizedBox(height: 8.h),
          Text(
            TranslationKeys.noData.tr,
            style: const TextStyle(color: Colors.black45),
          ),
        ],
      ),
    );
  }
}
