import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import '../../constants/app_colors.dart';
import '../../features/call/service/call_service.dart';
import 'call_incall_logic.dart';
import '../chat/chat_state.dart';
import '../chat/widgets/chat_gift_float_overlay.dart';
import '../../features/public_chat/public_chat_overlay.dart';
import 'widgets/remote_canvas_view.dart';
import 'widgets/preview_canvas_view.dart';
import '../../gen/assets.gen.dart';
import '../../widgets/marquee_text.dart';
import '../../features/pip/pip_service.dart';
import '../../features/pip/call_overlay_controller.dart';
import '../../features/pip/runtime/pip_controller.dart';
import '../../features/call/domain/call_state.dart';

import '../../services/user_service.dart';
import '../../widgets/coin_store_bottom_sheet.dart';
import '../../constants/recharge_from.dart';

/// 通话页（集成 ZEGO 推拉流）。
class CallInCallView extends GetView<CallInCallLogic> {
  const CallInCallView({super.key});

  @override
  Widget build(BuildContext context) {
    // 状态栏样式由全局浮层 CallSurface 统一控制，这里不再重复设置
    return const CallInCallContent();
  }

  // 本类已仅作为 PIP 宿主与调度，具体 UI 在 CallInCallContent 内实现。
}

/// 通话页主体内容（可作为独立页面或作为 PIP 的 below 页面复用）。
class CallInCallContent extends GetView<CallInCallLogic> {
  const CallInCallContent({super.key, this.externalRemote = false});

  /// 当为 true 时，不在本组件内渲染远端画布（由 CallSurface 统一渲染），
  /// 背景使用透明，便于叠加到单容器画布之上。
  final bool externalRemote;

  @override
  Widget build(BuildContext context) {
    // 结束通话或关闭浮层时，CallInCallLogic 可能已被释放；
    // 此时直接不渲染内容，避免 Obx/Get.find 抛异常。
    if (!Get.isRegistered<CallInCallLogic>()) {
      return const SizedBox.shrink();
    }
    final CallService service = controller.service;
    return Scaffold(
      backgroundColor: externalRemote ? Colors.transparent : Colors.black,
      body: Stack(
        children: [
          if (!externalRemote)
            IgnorePointer(
              ignoring: true,
              child: const RemoteCanvasView(host: CanvasHost.full),
            ),

          // 全屏点击切换工具栏显隐（覆盖在视频之上、控件之下）
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: controller.onScreenTap,
            ),
          ),

          // 本地预览（可拖动小窗，默认右上角，缩放为原来的 2/3）
          Obx(() {
            if (!Get.isRegistered<CallInCallLogic>()) {
              return const SizedBox.shrink();
            }
            const double scale = 2 / 3;
            final double w = 124.w * scale;
            final double h = 220.h * scale;
            final Size screen = MediaQuery.of(context).size;
            final double defaultLeft = screen.width - w - 16.w;
            final double defaultTop = MediaQuery.of(context).padding.top + 60.h;
            final double left = controller.previewLeft.value == 0
                ? defaultLeft
                : controller.previewLeft.value;
            final double top = controller.previewTop.value == 0
                ? defaultTop
                : controller.previewTop.value;
            final Duration animDur = controller.previewDragging.value
                ? Duration.zero
                : const Duration(milliseconds: 180);
            return AnimatedPositioned(
              duration: animDur,
              curve: Curves.easeOutCubic,
              left: left,
              top: top,
              child: GestureDetector(
                onPanStart: (_) => controller.previewDragging.value = true,
                behavior: HitTestBehavior.opaque,
                onPanUpdate: (details) {
                  // 使用最新位置作为基准，避免基于旧值累计误差
                  final Size screenNow = MediaQuery.of(context).size;
                  final double baseLeft = controller.previewLeft.value == 0
                      ? (screenNow.width - w - 16.w)
                      : controller.previewLeft.value;
                  final double baseTop = controller.previewTop.value == 0
                      ? (MediaQuery.of(context).padding.top + 60.h)
                      : controller.previewTop.value;
                  double nl = baseLeft + details.delta.dx;
                  double nt = baseTop + details.delta.dy;
                  nl = nl.clamp(8.w, screen.width - w - 8.w);
                  nt = nt.clamp(8.h, screen.height - h - 8.h);
                  controller.previewLeft.value = nl;
                  controller.previewTop.value = nt;
                },
                onPanEnd: (_) {
                  // 吸附左右边缘：与小窗拖拽逻辑一致
                  final Size screenNow = MediaQuery.of(context).size;
                  final double minX = 8.w;
                  final double maxX = screenNow.width - w - 8.w;
                  final double centerX = controller.previewLeft.value + w / 2;
                  controller.previewDragging.value = false;
                  controller.previewLeft.value = centerX < screenNow.width / 2
                      ? minX
                      : maxX;
                  // 竖直方向保持当前位置，但确保不越界
                  final double minY = 8.h;
                  final double maxY = screenNow.height - h - 8.h;
                  controller.previewTop.value = controller.previewTop.value
                      .clamp(minY, maxY);
                },
                child: SizedBox(
                  width: w,
                  height: h,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: IgnorePointer(
                      ignoring: true,
                      child: const PreviewCanvasView(host: CanvasHost.full),
                    ),
                  ),
                ),
              ),
            );
          }),

          // 翻转摄像头按钮（小窗口外部，与小窗口底部对齐，尺寸与预览同步缩放）
          Obx(() {
            if (!Get.isRegistered<CallInCallLogic>()) {
              return const SizedBox.shrink();
            }
            const double scale = 2 / 3;
            final double w = 124.w * scale;
            final double h = 220.h * scale;
            final Size screen = MediaQuery.of(context).size;
            final double defaultLeft = screen.width - w - 16.w;
            final double defaultTop = MediaQuery.of(context).padding.top + 60.h;
            final double left = controller.previewLeft.value == 0
                ? defaultLeft
                : controller.previewLeft.value;
            final double top = controller.previewTop.value == 0
                ? defaultTop
                : controller.previewTop.value;
            return Positioned(
              left: left,
              top: top + h - 30.w,
              child: SizedBox(
                width: 30.w,
                height: 30.w,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: controller.switchCamera,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black38,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(4.w),
                      child: Assets.images.facetimeCameraSwitchOutline.image(
                        fit: BoxFit.contain,
                        width: 22.w,
                        height: 22.w,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),

          // 顶部信息栏：全屏时显示“切换全屏/小窗 + 提示 + 余额/充值”
          Positioned(
            top: MediaQuery.of(context).padding.top + 0.h,
            left: 16.w,
            right: 16.w,
            child: Obx(() {
              if (!Get.isRegistered<CallInCallLogic>()) {
                return const SizedBox.shrink();
              }
              if (!controller.isFullMode.value) {
                return const SizedBox.shrink();
              }
              // 顶部栏无需使用昵称与计时，避免未使用变量告警
              final tip = service.current?.sysTips ?? '';
              final walletGold = UserService.to.goldDisplay;
              // 顶部区域常显（仅受全屏模式控制，不随底部工具栏/聊天区隐藏）
              return Row(
                children: [
                  // 最左：进入应用内画中画（全局宿主）
                  GestureDetector(
                    onTap: () {
                      try {
                        InAppPipController.to.beginShrinkToMini();
                      } catch (_) {}
                      CallPipService.to.present();
                      CallUiOverlayController.to.toPipMini();
                    },
                    behavior: HitTestBehavior.opaque,
                    child: Assets.images.facetimePipEnterOutline.image(
                      width: 24.w,
                      height: 24.w,
                      fit: BoxFit.contain,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  // 中间：提示（滚动字幕，从右向左）。tip 为空则不占位。
                  Expanded(
                    child: (tip.isEmpty)
                        ? const SizedBox.shrink()
                        : MarqueeText(
                            text: tip,
                            style: TextStyle(
                              color: AppColor.textColorText2.color,
                              fontSize: 12.sp,
                            ),
                            velocity: 40.0,
                            gap: 20.0,
                            forceScroll: true,
                          ),
                  ),
                  // 余额充值胶囊：弹出金币商店弹窗
                  GestureDetector(
                    onTap: () async {
                      try {
                        await CoinStoreBottomSheet.show(
                          from: RechargeFrom.videoCallingButton,
                        );
                      } catch (_) {}
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: .all(.circular(1000)),
                        color: Colors.black.withValues(alpha: 0.4),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 6.w,
                      ),
                      child: Row(
                        spacing: 4.w,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Assets.images.coinsIco.image(
                            width: 16.w,
                            height: 16.w,
                            fit: BoxFit.contain,
                          ),
                          Text(
                            walletGold,
                            style: TextStyle(
                              color: AppColor.textColorText2.color,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              height: 1,
                            ),
                          ),
                          Container(
                            width: 1.w,
                            height: 6.w,
                            color: Colors.white.withValues(alpha: 0.6),
                          ),
                          Text(
                            TranslationKeys.recharge.tr,
                            style: TextStyle(
                              color: const Color(0xFFFF5454),
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
          ),

          // 小窗模式：右上角时间
          Positioned(
            top: MediaQuery.of(context).padding.top + 4.h,
            right: 16.w,
            child: Obx(() {
              if (!Get.isRegistered<CallInCallLogic>()) {
                return const SizedBox.shrink();
              }
              if (controller.isFullMode.value) {
                return const SizedBox.shrink();
              }
              final seconds = controller.callSeconds.value;
              final mm = (seconds ~/ 60).toString().padLeft(2, '0');
              final ss = (seconds % 60).toString().padLeft(2, '0');
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  '$mm:$ss',
                  style: TextStyle(color: Colors.white, fontSize: 12.sp),
                ),
              );
            }),
          ),

          // 底部区域：公屏聊天 + 快捷语 + 控制区（统一纵向布局，整体固定在底部）
          Positioned(
            left: 0,
            right: 0,
            bottom: (12.w + MediaQuery.of(context).padding.bottom),
            child: Obx(() {
              if (!Get.isRegistered<CallInCallLogic>()) {
                return const SizedBox.shrink();
              }
              if (!controller.isFullMode.value) {
                return const SizedBox.shrink();
              }
              if (!controller.isToolBarVisible.value) {
                return const SizedBox.shrink();
              }

              // 公屏消息数据
              final bool chatVisible = controller.isPublicChatVisible.value;
              final list = controller.publicChat.messagesRx.toList(
                growable: false,
              );
              final bool showChat = chatVisible && list.isNotEmpty;

              // 快捷语数据
              final bool showQuick = controller.quickMessages.isNotEmpty;

              return AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: controller.isToolBarVisible.value ? 1.0 : 0.0,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (showChat) ...[
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: CallPublicChatOverlay(
                            messages: list,
                            maxWidth: 280.w,
                            maxHeight: 200.h,
                            onTranslate: controller.publicChat.translate,
                          ),
                        ),
                        SizedBox(height: 8.h),
                      ],
                      if (showQuick) ...[
                        _buildQuickMessageBar(controller),
                        SizedBox(height: 5.w),
                      ],
                      SizedBox(
                        height: 40.w,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _quickInputPill(controller),
                            const Spacer(),
                            Obx(
                              () => _buildControlButton(
                                iconWidget:
                                    CallService.to.cameraPreferredOn.value
                                    ? Assets.images.facetimeVideoOnOutline
                                          .image(
                                            width: 24.w,
                                            height: 24.w,
                                            fit: BoxFit.contain,
                                          )
                                    : Assets.images.facetimeVideoOffOutline
                                          .image(
                                            width: 24.w,
                                            height: 24.w,
                                            fit: BoxFit.contain,
                                          ),
                                onTap: controller.toggleCamera,
                              ),
                            ),
                            SizedBox(width: 16.w),
                            _giftButton(onTap: controller.openGiftSheet),
                            SizedBox(width: 16.w),
                            Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.topCenter,
                              children: [
                                _primaryHangup(
                                  onTap: controller.isHangupLoading.value
                                      ? null
                                      : controller.onHangup,
                                  loading: controller.isHangupLoading.value,
                                  size: 40,
                                ),
                                Positioned(
                                  top: -18.h,
                                  left: 0,
                                  right: 0,
                                  child: Obx(() {
                                    if (!Get.isRegistered<CallInCallLogic>()) {
                                      return const SizedBox.shrink();
                                    }
                                    final seconds =
                                        controller.callSeconds.value;
                                    final mm = (seconds ~/ 60)
                                        .toString()
                                        .padLeft(2, '0');
                                    final ss = (seconds % 60)
                                        .toString()
                                        .padLeft(2, '0');
                                    return Text(
                                      '$mm:$ss',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10.sp,
                                        height: 1.0,
                                      ),
                                    );
                                  }),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),

          // 顶/底蒙层与礼物浮层（仅通话中/连接中且全屏时显示）
          Obx(() {
            if (!Get.isRegistered<CallInCallLogic>()) {
              return const SizedBox.shrink();
            }
            if (!controller.isFullMode.value) {
              return const SizedBox.shrink();
            }
            final cs = CallService.to.state;
            if (cs != CallState.inCall && cs != CallState.connecting) {
              return const SizedBox.shrink();
            }
            return IgnorePointer(
              child: SizedBox.expand(
                child: Column(
                  children: [
                    Container(
                      height: 180.h,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x80000000), Colors.transparent],
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Padding(
                        padding: EdgeInsetsDirectional.only(start: 16.w),
                        child: Obx(() {
                          if (!Get.isRegistered<CallInCallLogic>()) {
                            return const SizedBox.shrink();
                          }
                          final List<ChatGiftFloatData> bubbles = controller
                              .giftFloatBubbles
                              .toList(growable: false);
                          if (bubbles.isEmpty) return const SizedBox.shrink();
                          return ChatGiftFloatOverlay(entries: bubbles);
                        }),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      height: 260.h,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Color(0x80000000), Colors.transparent],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // 以下为本页所需的私有方法（从 CallInCallView 拆出，保持独立复用）。
  // 底部快捷语条（横向滚动 Chip 列表），在底部控制区上方显示
  Widget _buildQuickMessageBar(CallInCallLogic controller) {
    final List<String> items = controller.quickMessages.toList(growable: false);
    if (items.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 44.w,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.w),
        separatorBuilder: (BuildContext context, int _) => SizedBox(width: 8.w),
        itemBuilder: (BuildContext context, int index) {
          final String text = items[index];
          return _quickChip(
            text: text,
            onTap: () => controller.sendQuickMessage(text),
          );
        },
      ),
    );
  }

  Widget _quickChip({required String text, required VoidCallback onTap}) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(8.w),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.w),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.50), // 50% 黑
            borderRadius: BorderRadius.circular(8.w),
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 14.sp, color: Colors.white),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }

  Widget _quickInputPill(CallInCallLogic controller) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        width: 105.w,
        height: 40.w,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        color: Colors.black.withValues(alpha: 0.5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                TranslationKeys.chatHintSayHello.tr,
                style: TextStyle(color: Colors.white70, fontSize: 12.sp),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: 8.w),
            Assets.images.facetimeEmojiIco.image(
              width: 20.w,
              height: 20.w,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }

  Widget _primaryHangup({
    required VoidCallback? onTap,
    bool loading = false,
    required double size,
  }) {
    final List<Color> colors = [
      AppColor.themeColorSecondary.color,
      AppColor.dangerColorDanger.color,
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size.w,
          height: size.w,
          child: Center(
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: colors),
              ),
              child: Material(
                color: Colors.transparent,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onTap,
                  child: SizedBox(
                    width: 40.w,
                    height: 40.w,
                    child: loading
                        ? Center(
                            child: SizedBox(
                              width: 24.w - 6.w,
                              height: 24.w - 6.w,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.2.w,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            ),
                          )
                        : Center(
                            child: Assets.images.facetimeCallEnd.image(
                              width: 24.w,
                              height: 24.w,
                              fit: BoxFit.contain,
                            ),
                          ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _giftButton({required VoidCallback onTap}) {
    return SizedBox(
      width: 40.w,
      height: 40.w,
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Ink(
            decoration: const BoxDecoration(shape: BoxShape.circle),
            child: Assets.images.giftBtn.image(
              width: 40.w,
              height: 40.w,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required Widget iconWidget,
    required VoidCallback? onTap,
    Color? backgroundColor,
  }) {
    return SizedBox(
      width: 40.w,
      height: 40.w,
      child: Center(
        child: Material(
          color: backgroundColor ?? Colors.black45,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 40.w,
              height: 40.w,
              child: Center(child: iconWidget),
            ),
          ),
        ),
      ),
    );
  }
}

// 已移除本页内的 PIP 小窗实现，改为全局宿主（GlobalPipHost）渲染。
