import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'package:flutter/services.dart';
import 'dart:math' as math;

import '../../i18n/index.dart';
import '../../constants/app_colors.dart';
import '../../features/call/service/call_service.dart';
import '../../widgets/app_image.dart';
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
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';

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
      resizeToAvoidBottomInset: false,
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
                      child: AppImage.asset(
                        name: Assets.images.facetimeCameraSwitchOutline.path,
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
                    child: AppImage.asset(
                      name: Assets.images.facetimePipEnterOutline.path,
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
                          AppImage.asset(
                            name: Assets.images.coinsIco.path,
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
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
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
            bottom: 0,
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
              final double bottomInset = controller.chatBottomInset.value;
              final double baseBottom = 12.w + MediaQuery.of(context).padding.bottom;
              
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
                  padding: EdgeInsets.fromLTRB(
                    16.w,
                    0,
                    16.w,
                    baseBottom + bottomInset,
                  ),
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
                            _quickInputPill(context, controller),
                            const Spacer(),
                            Obx(
                              () => _buildControlButton(
                                iconWidget: CallService.to.cameraPreferredOn.value
                                    ? AppImage.asset(
                                        name: Assets.images.facetimeVideoOnOutline.path,
                                        width: 24.w,
                                        height: 24.w,
                                        fit: BoxFit.contain,
                                      )
                                    : AppImage.asset(
                                        name: Assets.images.facetimeVideoOffOutline.path,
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
                                    final seconds = controller.callSeconds.value;
                                    final mm = (seconds ~/ 60).toString().padLeft(2, '0');
                                    final ss = (seconds % 60).toString().padLeft(2, '0');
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
                    // 使用 Expanded 约束中间区域，避免礼物浮层过多时溢出
                    Expanded(
                      child: Align(
                        alignment: AlignmentDirectional.topStart,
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
                    ),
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

  Widget _quickInputPill(BuildContext context, CallInCallLogic controller) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20.r),
      child: InkWell(
        onTap: () => _showInputSheet(context, controller),
        borderRadius: BorderRadius.circular(20.r),
        child: Ink(
          width: 105.w,
          height: 40.w,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(20.r),
          ),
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
              AppImage.asset(
                name: Assets.images.facetimeEmojiIco.path,
                width: 20.w,
                height: 20.w,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showInputSheet(
    BuildContext context,
    CallInCallLogic controller,
  ) async {
    // 使用 SmartDialog 避免干扰通话页的 Navigator/Overlay
    const String tag = 'call_input_sheet';
    SmartDialog.dismiss(tag: tag);
    controller.onInputSheetOpened();
    await SmartDialog.show(
      tag: tag,
      clickMaskDismiss: true,
      backType: SmartBackType.normal,
      alignment: Alignment.bottomCenter,
      // 透明遮罩，避免影响通话画面
      maskColor: Colors.transparent,
      animationTime: const Duration(milliseconds: 180),
      onDismiss: controller.onInputSheetClosed,
      builder: (_) => _CallInputSheet(
        controller: controller,
        onClose: () => SmartDialog.dismiss(tag: tag),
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
                            child: AppImage.asset(
                              name: Assets.images.facetimeCallEnd.path,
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
            child: AppImage.asset(
              name: Assets.images.giftBtn.path,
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

class _CallInputSheet extends StatefulWidget {
  const _CallInputSheet({
    required this.controller,
    required this.onClose,
  });

  final CallInCallLogic controller;
  final VoidCallback onClose;

  @override
  State<_CallInputSheet> createState() => _CallInputSheetState();
}

class _CallInputSheetState extends State<_CallInputSheet> {
  // 面板/键盘状态与高度模型
  bool _emojiVisible = false;
  double _keyboardHeight = 0; // 记录上一次键盘高度，供表情面板复用
  final double _fallbackPanelHeight = 300; // 无法获取键盘高度时的兜底高度
  bool _pendingKeyboardSwap = false; // 表情->键盘过程，等待键盘完全弹出再切换
  double _lastChatInset = 0;
  void _ensureKeyboardHeightFallback() {
    if (_keyboardHeight <= 0) {
      _keyboardHeight = _fallbackPanelHeight;
    }
  }

  @override
  void initState() {
    super.initState();
    // 首帧后请求焦点，确保软键盘弹出
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        widget.controller.textInputFocusNode.requestFocus();
      } catch (_) {}
    });
  }

  @override
  void dispose() {
    _emojiVisible = false;
    try {
      widget.controller.textInputFocusNode.unfocus();
    } catch (_) {}
    // 恢复聊天区域 inset
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) return; // 已卸载，无需再改
      try {
        widget.controller.setChatBottomInset(0);
      } catch (_) {}
    });
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final CallInCallLogic controller = widget.controller;
    final MediaQueryData mq = MediaQuery.of(context);
    final double keyboardHeight = mq.viewInsets.bottom;
    final double safeBottom = mq.padding.bottom;

    final _OverlayHeights h = _OverlayHeights.compute(
      keyboardHeight: keyboardHeight,
      lastKeyboardHeight: _keyboardHeight,
      fallbackHeight: _fallbackPanelHeight,
      safeBottom: safeBottom,
      emojiVisible: _emojiVisible,
      pendingKeyboard: _pendingKeyboardSwap,
    );

    _keyboardHeight = h.lastKeyboardHeight; // 持久化最新键盘高度

    if (_pendingKeyboardSwap && keyboardHeight > 0 && _emojiVisible) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {
          _emojiVisible = false;
          _pendingKeyboardSwap = false;
        });
      });
    }

    // 同步聊天区底部内边距（延迟到本帧结束，避免 build 中触发重建）
    if (h.chatInset != _lastChatInset) {
      _lastChatInset = h.chatInset;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        try {
          widget.controller.setChatBottomInset(h.chatInset);
        } catch (_) {}
      });
    }

    return MediaQuery(
      // 去掉系统 viewInsets 对本弹层的重新布局，由我们自己用 spacerHeight 控制
      data: mq.copyWith(viewInsets: EdgeInsets.zero),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SafeArea(
            top: false,
            bottom: false,
            child: _buildInputBar(controller),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 60),
            curve: Curves.easeOut,
            height: h.spacerHeight,
            child: _emojiVisible
                ? _buildEmojiPanel(controller, h.panelContentHeight, safeBottom)
                : SizedBox(height: safeBottom),
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar(CallInCallLogic controller) {
    return Container(
      width: 375.w,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.w),
      color: const Color(0xFF1A1A1A),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.w),
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2E),
                borderRadius: BorderRadius.circular(20.w),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: 20.w,
                        maxHeight: 96.w,
                      ),
                      child: TextField(
                        controller: controller.textInputController,
                        focusNode: controller.textInputFocusNode,
                        cursorColor: const Color(0xFFFF7A00),
                        keyboardType: TextInputType.multiline,
                        textInputAction: TextInputAction.newline,
                        minLines: 1,
                        maxLines: 4,
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: const Color(0xFFE6E6E8),
                          height: 1.2,
                        ),
                        onTap: () {
                          if (_emojiVisible) {
                            setState(() => _emojiVisible = false);
                          }
                        },
                        decoration: InputDecoration(
                          isCollapsed: true,
                          border: InputBorder.none,
                          hintText: TranslationKeys.chatHintSayHello.tr,
                          hintStyle: TextStyle(
                            fontSize: 14.sp,
                            color: const Color(0xFF8F8F93),
                          ),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  GestureDetector(
                    onTap: _toggleEmoji,
                    child: SizedBox(
                      width: 28.w,
                      height: 28.w,
                      child: Center(
                        child: AppImage.asset(
                          name: Assets.images.facetimeEmojiIco.path,
                          width: 22.w,
                          height: 22.w,
                          fit: BoxFit.contain,
                          color: const Color(0xFFB8B8BC),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Obx(() {
            final bool sending = controller.isSendingText.value;
            return GestureDetector(
              onTap: sending
                  ? null
                  : () async {
                      final bool ok = await controller.sendTypedMessage();
                      if (ok) widget.onClose();
                    },
              child: SizedBox(
                width: 34.w,
                height: 34.w,
                child: Center(
                  child: sending
                      ? SizedBox(
                          width: 18.w,
                          height: 18.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.w,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFFFF7A00),
                            ),
                          ),
                        )
                      : AppImage.asset(
                          name: Assets.images.sendIco.path,
                          width: 22.w,
                          height: 22.w,
                          fit: BoxFit.contain,
                          color: const Color(0xFFFF7A00),
                        ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildEmojiPanel(
    CallInCallLogic controller,
    double contentHeight,
    double bottomPadding,
  ) {
    return Container(
      width: 375.w,
      color: const Color(0xFF1A1A1A),
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: EmojiPicker(
        onEmojiSelected: (Category? _, Emoji emoji) {
          _appendEmoji(controller, emoji.emoji);
        },
        onBackspacePressed: () => _backspace(controller),
        config: Config(
          height: contentHeight,
          checkPlatformCompatibility: false,
          emojiViewConfig: EmojiViewConfig(
            columns: 8,
            emojiSizeMax: 28.sp,
            verticalSpacing: 8.h,
            horizontalSpacing: 8.w,
            backgroundColor: const Color(0xFF1A1A1A),
            gridPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
            recentsLimit: 30,
            noRecents: Center(
              child: Text(
                TranslationKeys.chatEmojiRecentsEmpty.tr,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.white.withValues(alpha: 0.45),
                ),
              ),
            ),
            buttonMode: ButtonMode.MATERIAL,
          ),
          categoryViewConfig: CategoryViewConfig(
            backgroundColor: const Color(0xFF1A1A1A),
            iconColor: Colors.white.withValues(alpha: 0.35),
            iconColorSelected: Colors.white,
            indicatorColor: Colors.white,
            tabBarHeight: 36.h,
            recentTabBehavior: RecentTabBehavior.RECENT,
          ),
          bottomActionBarConfig: const BottomActionBarConfig(
            enabled: false,
          ),
        ),
      ),
    );
  }

  void _toggleEmoji() {
    if (_emojiVisible) {
      // 表情 -> 键盘：先请求键盘，待键盘高度上报后再隐藏表情面板
      _pendingKeyboardSwap = true;
      widget.controller.textInputFocusNode.requestFocus();
      setState(() {});
    } else {
      // 关闭键盘，显示表情面板
      widget.controller.textInputFocusNode.unfocus();
      // 强制收起系统键盘，避免与面板重叠
      SystemChannels.textInput.invokeMethod('TextInput.hide');
      Future.delayed(const Duration(milliseconds: 40), () {
        if (!mounted) return;
        setState(() {
          _emojiVisible = true;
          _pendingKeyboardSwap = false;
          _ensureKeyboardHeightFallback();
          // 面板模式下也强制保持聊天区/工具条可见
          widget.controller.onInputSheetOpened();
        });
      });
    }
  }

  void _appendEmoji(CallInCallLogic controller, String emoji) {
    final TextEditingController tc = controller.textInputController;
    final TextSelection sel = tc.selection;
    final String text = tc.text;
    final int base = sel.isValid ? sel.start : text.length;
    final int extent = sel.isValid ? sel.end : text.length;
    final String before = text.substring(0, base);
    final String after = text.substring(extent);
    final String next = '$before$emoji$after';
    tc.text = next;
    final int newOffset = (before + emoji).length;
    tc.selection = TextSelection.collapsed(offset: newOffset);
  }

  void _backspace(CallInCallLogic controller) {
    final TextEditingController tc = controller.textInputController;
    final TextSelection sel = tc.selection;
    final String text = tc.text;
    if (text.isEmpty) return;
    if (sel.isCollapsed) {
      final String trimmed = _removeLastGrapheme(text);
      tc.text = trimmed;
      tc.selection = TextSelection.collapsed(offset: trimmed.length);
    } else {
      final int base = sel.start;
      final int extent = sel.end;
      final String before = text.substring(0, base);
      final String after = text.substring(extent);
      final String next = before + after;
      tc.text = next;
      tc.selection = TextSelection.collapsed(offset: before.length);
    }
  }

  String _removeLastGrapheme(String text) {
    if (text.isEmpty) return text;
    // 使用 Runes 迭代处理复合 emoji，避免半个 code unit 删除
    final List<String> graphemes = text.characters.toList();
    if (graphemes.isEmpty) return text;
    graphemes.removeLast();
    return graphemes.join();
  }
}

/// 统一管理输入弹层相关高度，减少散落计算
class _OverlayHeights {
  _OverlayHeights({
    required this.panelHeight,
    required this.panelContentHeight,
    required this.spacerHeight,
    required this.chatInset,
    required this.lastKeyboardHeight,
  });

  final double panelHeight;
  final double panelContentHeight;
  final double spacerHeight;
  final double chatInset;
  final double lastKeyboardHeight;

  static const double _minPanel = 260.0;
  static const double _maxPanel = 420.0;
  static const double _minContent = 220.0;

  static _OverlayHeights compute({
    required double keyboardHeight,
    required double lastKeyboardHeight,
    required double fallbackHeight,
    required double safeBottom,
    required bool emojiVisible,
    required bool pendingKeyboard,
  }) {
    double nextKeyboardHeight = lastKeyboardHeight;
    if (keyboardHeight > 0) nextKeyboardHeight = keyboardHeight;

    double panelHeight = nextKeyboardHeight > 0 ? nextKeyboardHeight : fallbackHeight;
    panelHeight = panelHeight.clamp(_minPanel, _maxPanel);

    double content = panelHeight - safeBottom;
    if (content < 0) content = panelHeight;
    content = math.max(_minContent, content);

    final bool needSpace = emojiVisible || keyboardHeight > 0 || pendingKeyboard;
    final double spacer = needSpace ? panelHeight + safeBottom : 0;
    final double chatInset = needSpace ? panelHeight : 0;

    return _OverlayHeights(
      panelHeight: panelHeight,
      panelContentHeight: content,
      spacerHeight: spacer,
      chatInset: chatInset,
      lastKeyboardHeight: nextKeyboardHeight,
    );
  }
}

// 已移除本页内的 PIP 小窗实现，改为全局宿主（GlobalPipHost）渲染。
