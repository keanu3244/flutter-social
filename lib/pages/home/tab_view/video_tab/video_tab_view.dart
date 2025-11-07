import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:extended_image/extended_image.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:inke_1v1_demo/constants/app_colors.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import 'package:svgaplayer_flutter_rhr/svgaplayer_flutter.dart';
import '../../../../widgets/rtl_mirror.dart';
import '../../../../routes/app_routes.dart';
import '../../../../constants/to_user_profile_from.dart';
import '../../../user_profile/user_profile_route.dart';

import '../../../../data/models/anchor_models.dart';
import '../../../chat/chat_arguments.dart';
import '../../../../data/models/im_models.dart' as im;
import 'video_tab_logic.dart';
import 'widgets/banner_carousel.dart';
import '../../../../i18n/index.dart';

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
            child: Assets.images.headBg.image(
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
            // 读取 RxList 以触发刷新（切换到 EasyRefresh）
            final List<AnchorItem> items = List<AnchorItem>.from(logic.anchors);
            return Scrollbar(
              controller: _scrollController,
              thumbVisibility: true,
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
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12.w,
                                mainAxisSpacing: 12.h,
                                childAspectRatio: 332 / 458,
                              ),
                          delegate: SliverChildBuilderDelegate(
                            // 使用 builder 懒加载子项
                            (context, index) =>
                                _AnchorCard(item: items[index], logic: logic),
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
  const _AnchorCard({required this.item, required this.logic});

  final AnchorItem item;
  final VideoTabLogic logic;

  @override
  State<_AnchorCard> createState() => _AnchorCardState();
}

class _AnchorCardState extends State<_AnchorCard> {
  @override
  void initState() {
    super.initState();
    // 列表项刚挂载即视为可见（Sliver 会确保缓存范围内即触发 initState）
    widget.logic.updateAnchorVisibility(widget.item.uid.toInt(), true);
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

  String? get _statusText {
    final txt = widget.item.clientShow?.showText;
    if (txt == null || txt.trim().isEmpty) return null;
    return txt.trim();
  }

  Color? get _statusColor {
    final colorStr = widget.item.clientShow?.statusColor; // like '#01df85'
    if (colorStr == null || colorStr.isEmpty) return null;
    try {
      final value = int.parse(colorStr.replaceFirst('#', '0xff'));
      return Color(value);
    } catch (_) {
      return null;
    }
  }

  // 是否在线
  bool get _isOnline =>
      widget.item.clientShow?.status == ClientShowStatus.online;

  // 是否忙碌
  bool get _isBusy => widget.item.clientShow?.status == ClientShowStatus.busy;

  // 是否正在通话
  bool get _isInCall =>
      widget.item.clientShow?.status == ClientShowStatus.inCall;

  ClientShowStatus? get _status => widget.item.clientShow?.status;

  @override
  Widget build(BuildContext context) {
    final AnchorItem item = widget.item;
    return GestureDetector(
      onTap: () {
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
              ExtendedImage.network(
                item.portrait,
                fit: BoxFit.cover,
                cache: true,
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
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
                decoration: BoxDecoration(
                  color: AppColor.opacityColorBlack30.color,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6.w,
                  children: [
                    if (_isOnline || _isBusy || _isInCall)
                      Container(
                        width: 8.w,
                        height: 8.w,
                        decoration: BoxDecoration(
                          color: _statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    if (_statusText != null)
                      Text(
                        _statusText!,
                        style: TextStyle(color: Colors.white, fontSize: 12.sp),
                      ),
                  ],
                ),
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
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(2.r),
                                  child: ExtendedImage.network(
                                    item.countryFlag,
                                    width: 16.w,
                                    height: 16.w,
                                    fit: BoxFit.contain,
                                    cache: true,
                                    loadStateChanged: (state) {
                                      if (state.extendedImageLoadState ==
                                          LoadState.failed) {
                                        return const SizedBox.shrink();
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              Expanded(
                                child: Text(
                                  item.countryName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8.w),
                    // Placeholder for call/chat icon depending on status
                    _ActionButton(status: _status, item: item),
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
  const _ActionButton({required this.status, required this.item});
  final ClientShowStatus? status;
  final AnchorItem item;

  @override
  Widget build(BuildContext context) {
    // status==1 show video-call like; otherwise show chat icon
    final bool showCall = status == ClientShowStatus.online;
    return InkWell(
      onTap: () {
        if (showCall) {
          // 预留：后续接入视频通话
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(TranslationKeys.call.tr)),
          );
          return;
        }

        // 发送消息按钮：跳转聊天页
        final int peerUid = item.uid.toInt();
        final String peerName = (item.nick).trim().isNotEmpty
            ? item.nick.trim()
            : peerUid.toString();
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
                    child: SVGASimpleImage(
                      assetsName: Assets.images.callBtnSvga,
                    ),
                  ),
                )
              : Assets.images.chatBtn.image(
                  width: 40.w,
                  height: 40.w,
                  matchTextDirection: true,
                ),
        ),
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEFEFEF),
      child: Center(
        child: Assets.images.emptyIco.image(width: 32.w, height: 32.w),
      ),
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
