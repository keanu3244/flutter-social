import 'dart:async' show unawaited;

import 'package:easy_refresh/easy_refresh.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
// 引入 ScrollDirection 枚举定义
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/constants/app_colors.dart';
import 'package:inke_1v1_demo/constants/tracking_events.dart';
import 'package:inke_1v1_demo/core/utils/track.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import 'package:inke_1v1_demo/widgets/app_image.dart';

import '../../../../constants/to_user_profile_from.dart';
import '../../../../data/models/anchor_models.dart';
import '../../../../data/models/im_models.dart' as im;
import '../../../../data/models/link_models.dart' show CallFrom;
import '../../../../features/call/domain/call_state.dart';
import '../../../../features/call/service/call_service.dart';
import '../../../../i18n/index.dart';
import '../../../../routes/app_routes.dart';
import '../../../../services/app_config_service.dart';
import '../../../../widgets/rtl_mirror.dart';
import '../../../../widgets/svga_player.dart';
import '../../../chat/chat_arguments.dart';
import '../../../user_profile/user_profile_route.dart';
import 'video_tab_logic.dart';
import 'widgets/banner_carousel.dart';

class VideoTabView extends StatefulWidget {
  const VideoTabView({super.key});

  @override
  State<VideoTabView> createState() => _VideoTabViewState();
}

class _VideoTabViewState extends State<VideoTabView> {
  late final String _tag;

  // 列表滚动控制器（用于 Scrollbar 绑定）
  late final ScrollController _scrollController;

  // 轮播交互期间禁用刷新/加载，避免横滑误触发
  bool _disableRefreshAndLoad = false;

  @override
  void initState() {
    super.initState();
    _tag = UniqueKey().toString();
    Get.put(VideoTabLogic(), tag: _tag);
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    Get.delete<VideoTabLogic>(tag: _tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<VideoTabLogic>(tag: _tag);
    // 顶部背景图在 HomeView 外层统一处理
    final double screenWidth = MediaQuery.of(context).size.width;
    final double headerHeight = screenWidth * (801 / 1501);
    return Stack(
      children: [
        // 底色（可按需更换为其他颜色）
        Container(color: Colors.white),
        // 顶部背景图（在 Scaffold 外层，位于状态栏下方，覆盖到 AppBar 区域后面）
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
            // 读取 Rx 状态：列表与首屏加载标记
            final List<AnchorItem> items = List<AnchorItem>.from(logic.anchors);
            final bool loading = logic.loadingFirstPage.value;
            return Scrollbar(
              controller: _scrollController,
              thumbVisibility: true,
              child: NotificationListener<ScrollNotification>(
                // 监听滚动开始/结束：滚动过程中不触发“可见即刷”，停止后再防抖刷新
                onNotification: (ScrollNotification n) {
                  if (n is ScrollStartNotification) {
                    logic.setScrolling(true);
                  } else if (n is ScrollEndNotification) {
                    logic.setScrolling(false);
                  } else if (n is UserScrollNotification && n.direction == ScrollDirection.idle) {
                    logic.setScrolling(false);
                  }
                  return false;
                },
                child: EasyRefresh(
                  onRefresh: _disableRefreshAndLoad ? null : logic.loadData,
                  onLoad: _disableRefreshAndLoad ? null : logic.loadMore,
                  child: CustomScrollView(
                    controller: _scrollController,
                    slivers: [
                      // 顶部 Header：轮播图（占位符），随列表一起滚动
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
                          child: BannerCarousel(
                            onInteractionStart: () => setState(() {
                              _disableRefreshAndLoad = true;
                            }),
                            onInteractionEnd: () => setState(() {
                              _disableRefreshAndLoad = false;
                            }),
                          ),
                        ),
                      ),
                      if (items.isEmpty)
                        // 列表为空：优先显示骨架屏，其次空状态占位
                        if (loading)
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
                                (context, index) => const _AnchorCardSkeleton(),
                                childCount: 6, // 固定 6 个骨架项覆盖首屏
                                addAutomaticKeepAlives: false,
                                addRepaintBoundaries: true,
                                addSemanticIndexes: false,
                              ),
                            ),
                          )
                        else
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 48.h),
                              child: const _EmptyPlaceholder(),
                            ),
                          )
                      else ...[
                        SliverToBoxAdapter(child: SizedBox(height: 12.h)),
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
                              // 使用 builder 懒加载子项
                              (context, index) => _AnchorCard(
                                key: ValueKey(items[index].uid),
                                item: items[index],
                                logic: logic,
                                index: index,
                              ),
                              childCount: items.length,
                              // 性能优化：不需要为无状态子项保活，减少元素树开销
                              addAutomaticKeepAlives: false,
                              // 保持重绘边界，避免整网格重绘
                              addRepaintBoundaries: true,
                              // 语义索引关闭，略微减少构建开销
                              addSemanticIndexes: false,
                            ),
                          ),
                        ),
                        SliverToBoxAdapter(child: SizedBox(height: 12.h)),
                      ],
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

// 顶部背景图已移至 HomeView 外层，此处不再需要固定头图委托

/// 单个主播卡片：
/// - 负责在生命周期回调中通知 Logic 当前 UID 是否处于渲染状态；
/// - 使用生命周期而非几何计算判断可见性，保证实现简单可靠；
/// - 同时承担用户点击跳转、展示在线状态、基础信息等 UI。
class _AnchorCard extends StatefulWidget {
  const _AnchorCard({
    super.key,
    required this.item,
    required this.logic,
    required this.index,
  });

  final AnchorItem item;
  final VideoTabLogic logic;
  final int index;

  @override
  State<_AnchorCard> createState() => _AnchorCardState();
}

class _AnchorCardState extends State<_AnchorCard> {
  @override
  void initState() {
    super.initState();
    // 列表项刚挂载即视为可见（Sliver 会确保缓存范围内即触发 initState）
    widget.logic.updateAnchorVisibility(widget.item.uid.toInt(), true);
    // 上报首页推荐曝光埋点
    _trackShow();
  }

  /// 上报首页推荐曝光埋点
  void _trackShow() {
    final item = widget.item;
    // 计算行号：每行 2 个卡片，index 从 0 开始
    final int row = (widget.index ~/ 2) + 1;
    Track.homeRecommendShow(
      uid: item.uid.toInt(),
      pos: row.toString(),
      area: 0, // 默认区域，后续可根据业务扩展
      options: 'All', // 默认选项，后续可根据筛选条件扩展
      videoType: VideoType.paid, // 默认付费类型，后续可根据主播属性判断
    );
  }

  @override
  void didUpdateWidget(covariant _AnchorCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.logic != widget.logic) {
      // 父级更新了 Logic 实例，需先解绑旧 UID 再绑定新 UID
      oldWidget.logic.updateAnchorVisibility(oldWidget.item.uid.toInt(), false);
      widget.logic.updateAnchorVisibility(widget.item.uid.toInt(), true);
      return;
    }
    if (oldWidget.item.uid != widget.item.uid) {
      // 复用 State 渲染新数据时，主动回收旧 UID 避免重复请求
      widget.logic.updateAnchorVisibility(oldWidget.item.uid.toInt(), false);
      widget.logic.updateAnchorVisibility(widget.item.uid.toInt(), true);
    }
  }

  @override
  void dispose() {
    // 列表项被回收后立即移除可见 UID，避免后台轮询多余用户
    widget.logic.updateAnchorVisibility(widget.item.uid.toInt(), false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AnchorItem item = widget.item;
    return GestureDetector(
      onTap: () {
        // 上报首页推荐点击埋点
        Track.homeRecommendClick(
          toUid: item.uid.toInt(),
          options: 'All',
          callFrom: CallFrom.home, // 首页封面点击
          videoType: VideoType.paid,
          pos: widget.index.toString(),
        );
        // 跳转到用户资料页，携带 uid 与 from（枚举）
        AppRoute.userProfile.toNamed(
          arguments: UserProfileArguments(
            uid: item.uid.toInt(),
            from: ToUserProfileFrom.homeAnchorCover,
          ),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Cover image
            if (item.portrait.isNotEmpty)
              AppImage.network(
                url: item.portrait,
                fit: BoxFit.cover,
                // 性能：失败/加载态使用轻量占位
                loadStateChanged: (state) {
                  switch (state.extendedImageLoadState) {
                    case LoadState.loading:
                      return const _ImagePlaceholder();
                    case LoadState.failed:
                      return const _ImagePlaceholder();
                    case LoadState.completed:
                      return null; // 返回默认图片
                  }
                },
              )
            else
              const _ImagePlaceholder(),

            // Top-left status chip
            Positioned(
              top: 8.w,
              left: 8.w,
              child: _StatusChip(
                logic: widget.logic,
                uid: item.uid.toInt(),
                fallback: item.clientShow,
              ),
            ),

            // Bottom gradient info bar
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Color.fromARGB(180, 0, 0, 0),
                      Color.fromARGB(0, 0, 0, 0),
                    ],
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.nick,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 6.h),
                          Row(
                            spacing: 6.w,
                            children: [
                              // Country flag placeholder (as small square image if provided)
                              if (item.countryFlag.isNotEmpty)
                                AppImage.network(
                                  url: item.countryFlag,
                                  width: 16.w,
                                  height: 16.w,
                                  fit: BoxFit.contain,
                                  borderRadius: BorderRadius.circular(2.r),
                                  loadStateChanged: (state) {
                                    if (state.extendedImageLoadState == LoadState.failed) {
                                      return const SizedBox.shrink();
                                    }
                                    return null;
                                  },
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    // 呼叫 / 聊天按钮：根据在线状态动态切换
                    _ActionButton(logic: widget.logic, item: item, index: widget.index),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.logic,
    required this.item,
    required this.index,
  });

  final VideoTabLogic logic;
  final AnchorItem item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final CallService callService = Get.find<CallService>();
    return Obx(() {
      final CallState callState = callService.state;
      final bool isIdle = callState == CallState.idle;
      final status = (logic.statusFor(item.uid.toInt())?.status) ?? item.clientShow?.status;
      // 加白模式下不显示呼叫按钮，直接显示消息按钮
      final bool isJiaBai = AppConfigService.to.hasJiaBai;
      final bool showCall = !isJiaBai && isIdle && status == ClientShowStatus.online;

      return InkWell(
        onTap: () {
          final statusTap = (logic.statusFor(item.uid.toInt())?.status) ?? item.clientShow?.status;
          final bool canCall = !isJiaBai && callService.state == CallState.idle && statusTap == ClientShowStatus.online;
          if (canCall) {
            // 上报首页推荐点击埋点（呼叫按钮）
            Track.homeRecommendClick(
              toUid: item.uid.toInt(),
              options: 'All',
              callFrom: CallFrom.home, // 首页呼叫按钮
              videoType: VideoType.paid,
              pos: index.toString(),
            );
            final int peerUid = item.uid.toInt();
            unawaited(
              callService.callUser(peerUid: peerUid, source: CallFrom.home),
            );
            return;
          }

          // 上报首页推荐点击埋点（消息按钮）
          Track.homeRecommendClick(
            toUid: item.uid.toInt(),
            options: 'All',
            callFrom: CallFrom.home, // 首页消息按钮
            videoType: VideoType.paid,
            pos: index.toString(),
          );
          // 发送消息按钮：跳转聊天页
          final int peerUid = item.uid.toInt();
          final String peerName = (item.nick).trim().isNotEmpty ? item.nick.trim() : peerUid.toString();
          final ChatArguments args = ChatArguments(
            contactId: null,
            peerUid: peerUid,
            peerName: peerName,
            peerAvatar: item.portrait,
            from: im.IMSendMessageFrom.home,
            isOfficial: item.isOfficial,
          );
          AppRoute.chat.toNamed(arguments: args, preventDuplicates: false);
        },
        child: SizedBox(
          width: 40.w,
          height: 40.w,
          child: Center(
            child: showCall
                ? SizedBox(
                    width: 40.w,
                    height: 40.w,
                    // SVGA 不支持 matchTextDirection，这里用 RtlMirror 在 RTL 下自动镜像
                    child: RtlMirror(
                      child: SvgaPlayer(
                        source: SvgaSource.asset(Assets.images.callBtnSvga),
                      ),
                    ),
                  )
                : AppImage.asset(
                    name: Assets.images.chatBtn.path,
                    width: 40.w,
                    height: 40.w,
                    matchTextDirection: true,
                  ),
          ),
        ),
      );
    });
  }
}

/// 状态徽标（左上角）：仅订阅单个 UID 的在线状态，避免整卡片重建
class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.logic, required this.uid, this.fallback});

  final VideoTabLogic logic;
  final int uid;
  final StatusClientShow? fallback;

  // 简单的颜色解析缓存，减少重复解析开销
  static final Map<String, Color> _colorCache = <String, Color>{};

  Color? _parseColor(String? hex) {
    if (hex == null || hex.isEmpty) return null;
    return _colorCache.putIfAbsent(hex, () {
      try {
        return Color(int.parse(hex.replaceFirst('#', '0xff')));
      } catch (_) {
        return const Color(0xFF01DF85); // 回退到一个主题色，避免崩溃
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final StatusClientShow? s = logic.statusFor(uid) ?? fallback;
      if (s == null) {
        // 无可展示状态时不显示徽标容器，以减少遮挡
        return const SizedBox.shrink();
      }
      final String text = (s.showText).trim();
      final bool showDot = s.status == ClientShowStatus.online || s.status == ClientShowStatus.busy || s.status == ClientShowStatus.inCall;
      final Color? dotColor = _parseColor(s.statusColor);
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
        decoration: BoxDecoration(
          color: AppColor.opacityColorBlack30.color,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6.w,
          children: [
            if (showDot)
              Container(
                width: 8.w,
                height: 8.w,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
            if (text.isNotEmpty)
              Text(
                text,
                style: TextStyle(color: Colors.white, fontSize: 12.sp),
              ),
          ],
        ),
      );
    });
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEFEFEF),
      child: Center(
        child: AppImage.asset(name: Assets.images.emptyIco.path, width: 32.w, height: 32.w),
      ),
    );
  }
}

/// 主播卡片骨架项（带“呼吸动画”）：
/// - 通过 AnimationController 周期性在底色与高亮色之间过渡，模拟呼吸效果；
/// - 仅在首屏无缓存时渲染，避免已有内容场景下的视觉干扰与重绘开销。
class _AnchorCardSkeleton extends StatefulWidget {
  const _AnchorCardSkeleton();

  @override
  State<_AnchorCardSkeleton> createState() => _AnchorCardSkeletonState();
}

class _AnchorCardSkeletonState extends State<_AnchorCardSkeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _ac;
  late final Animation<double> _anim;

  // 基础与高亮颜色（浅灰 → 更浅灰）
  static const Color _base = Color(0xFFEDEDED);
  static const Color _highlight = Color(0xFFF5F5F5);

  @override
  void initState() {
    super.initState();
    // 1.2s 循环的呼吸动画，缓入缓出并往返
    _ac = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ac, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, child) {
        // 根据动画进度在两种颜色之间插值
        final Color bg = Color.lerp(_base, _highlight, _anim.value)!;
        final Color chip = Color.lerp(
          const Color(0xFFDDDDDD),
          const Color(0xFFEAEAEA),
          _anim.value,
        )!;
        // 文本条采用白色不同不透明度，随动画轻微波动
        final double t = _anim.value;
        final Color bar1 = Colors.white.withValues(alpha: 0.55 + 0.15 * t);
        final Color bar2 = Colors.white.withValues(alpha: 0.30 + 0.15 * t);
        final Color fab = Colors.white.withValues(alpha: 0.45 + 0.15 * t);

        return ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 背景块（模拟封面图）
              Container(color: bg),
              // 左上角状态徽标占位（随动画明暗变化）
              Positioned(
                top: 8.w,
                left: 8.w,
                child: Container(
                  width: 64.w,
                  height: 20.w,
                  decoration: BoxDecoration(
                    color: chip,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
              // 底部信息占位条
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 12.h,
                  ),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Color.fromARGB(160, 0, 0, 0),
                        Color.fromARGB(0, 0, 0, 0),
                      ],
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 16.sp,
                              width: 120.w,
                              decoration: BoxDecoration(
                                color: bar1,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Container(
                              height: 12.sp,
                              width: 80.w,
                              decoration: BoxDecoration(
                                color: bar2,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      // 右侧按钮占位（呼吸明暗）
                      Container(
                        width: 40.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: fab,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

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
