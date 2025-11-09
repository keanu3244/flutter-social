import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import '../../constants/app_colors.dart';
import '../../features/call/service/call_service.dart';
import 'call_incall_logic.dart';
import '../chat/chat_state.dart';
import '../chat/widgets/chat_gift_float_overlay.dart';
import 'widgets/call_public_chat_overlay.dart';
import '../../routes/app_routes.dart';
import '../../gen/assets.gen.dart';
import 'call_ui_specs.dart';
import '../../services/user_service.dart';

/// 通话页（集成 ZEGO 推拉流）。
class CallInCallView extends GetView<CallInCallLogic> {
  const CallInCallView({super.key});

  @override
  Widget build(BuildContext context) {
    final CallService service = controller.service;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 远端视频（全屏）
          Obx(() {
            final Widget content =
                controller.playViewWidget.value ?? _placeholder();
            return IgnorePointer(ignoring: true, child: content);
          }),

          // 全屏点击切换工具栏显隐（覆盖在视频之上、控件之下）
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: controller.toggleToolbar,
            ),
          ),

          // 本地预览（可拖动小窗，默认右上角）
          Obx(() {
            final double w = CallUISpec.previewWidth.w;
            final double h = CallUISpec.previewHeight.h;
            final Size screen = MediaQuery.of(context).size;
            final double defaultLeft =
                screen.width - w - CallUISpec.previewRightSpacing.w;
            final double defaultTop =
                MediaQuery.of(context).padding.top +
                CallUISpec.previewTopSpacing.h;
            final double left = controller.previewLeft.value == 0
                ? defaultLeft
                : controller.previewLeft.value;
            final double top = controller.previewTop.value == 0
                ? defaultTop
                : controller.previewTop.value;
            return Positioned(
              left: left,
              top: top,
              child: GestureDetector(
                onPanUpdate: (details) {
                  double nl = left + details.delta.dx;
                  double nt = top + details.delta.dy;
                  nl = nl.clamp(8.w, screen.width - w - 8.w);
                  nt = nt.clamp(8.h, screen.height - h - 8.h);
                  controller.previewLeft.value = nl;
                  controller.previewTop.value = nt;
                },
                child: SizedBox(
                  width: w,
                  height: h,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      CallUISpec.previewRadius.r,
                    ),
                    child: Stack(
                      children: [
                        Obx(() {
                          final pv = controller.previewViewWidget.value;
                          // 关闭摄像头或预览未就绪时，使用本人头像占位
                          if (!controller.isCameraOn.value || pv == null) {
                            final selfAvatar =
                                UserService.to.userInfo?.portrait ?? '';
                            if (selfAvatar.isNotEmpty) {
                              return Image.network(
                                selfAvatar,
                                fit: BoxFit.cover,
                              );
                            }
                            return _miniPlaceholder();
                          }
                          return DecoratedBox(
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.2),
                                  blurRadius: 8,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: IgnorePointer(ignoring: true, child: pv),
                          );
                        }),
                        Positioned(
                          left: 8,
                          bottom: 8,
                          child: SizedBox(
                            width: 36,
                            height: 36,
                            child: Material(
                              color: Colors.black45,
                              shape: const CircleBorder(),
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: controller.switchCamera,
                                child: Center(
                                  child: Assets
                                      .images
                                      .facetimeCameraSwitchOutline
                                      .image(
                                        width: 22,
                                        height: 22,
                                        fit: BoxFit.contain,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),

          // 顶部信息栏：全屏时显示“切换全屏/小窗 + 提示 + 余额/充值”
          Positioned(
            top:
                MediaQuery.of(context).padding.top +
                CallUISpec.topBarExtraTop.h,
            left: CallUISpec.pageHorizontalPadding.w,
            right: CallUISpec.pageHorizontalPadding.w,
            child: Obx(() {
              if (!controller.isFullMode.value) return const SizedBox.shrink();
              // 顶部栏无需使用昵称与计时，避免未使用变量告警
              final tip = service.current?.sysTips ?? '';
              final walletGold = UserService.to.goldDisplay;
              return AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: controller.isToolBarVisible.value ? 1.0 : 0.0,
                child: Row(
                  children: [
                    // 最左：进入小窗（PiP）图标
                    GestureDetector(
                      onTap: controller.toggleMode,
                      behavior: HitTestBehavior.opaque,
                      child: SizedBox(
                        width: 32.w,
                        height: 32.w,
                        child: Center(
                          child: Assets.images.facetimePipEnterOutline.image(
                            width: 24.w,
                            height: 24.w,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    // 中间：提示（图标 + 文案）
                    Expanded(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: CallUISpec.tipIconBoxSize.w,
                            height: CallUISpec.tipIconBoxSize.w,
                            decoration: BoxDecoration(
                              color: Colors.black45,
                              borderRadius: BorderRadius.circular(
                                CallUISpec.tipIconRadius.r,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.campaign,
                              color: Colors.white,
                              size: 14.sp,
                            ),
                          ),
                          SizedBox(width: CallUISpec.tipSpacing.w),
                          Expanded(
                            child: Text(
                              tip.isNotEmpty
                                  ? tip
                                  : TranslationKeys.preparing.tr,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: CallUISpec.tipTextSize.sp,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // 余额充值胶囊（使用项目金币图标以贴近设计）
                    InkWell(
                      onTap: () => AppRoute.coinStore.toNamed(),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                          CallUISpec.walletCapsuleRadius.r,
                        ),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: CallUISpec.walletCapsuleHPadding.w,
                              vertical: CallUISpec.walletCapsuleVPadding.h,
                            ),
                            color: Colors.black.withValues(alpha: 0.4),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Assets.images.coinsIco.image(
                                  width: CallUISpec.walletIconSize.w,
                                  height: CallUISpec.walletIconSize.w,
                                  fit: BoxFit.contain,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  walletGold,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: CallUISpec.walletTextSize.sp,
                                  ),
                                ),
                                SizedBox(width: 6.w),
                                Container(
                                  width: 1.w,
                                  height: CallUISpec.walletDividerHeight.h,
                                  color: Colors.white.withValues(
                                    alpha: CallUISpec.walletDividerAlpha,
                                  ),
                                ),
                                SizedBox(width: 6.w),
                                Text(
                                  TranslationKeys.recharge.tr,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: CallUISpec.walletTextSize.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),

          // 小窗模式：右上角时间
          Positioned(
            top: MediaQuery.of(context).padding.top + 4.h,
            right: CallUISpec.pageHorizontalPadding.w,
            child: Obx(() {
              if (controller.isFullMode.value) return const SizedBox.shrink();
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

          // 底部控制区（两行）：第一行状态按钮（麦克风/扬声器/摄像头），第二行：切相机 / 挂断 / 礼物 + 计时
          Positioned(
            left: 0,
            right: 0,
            // 工具区贴近底部（保留 12 的视觉留白 + 安全区）
            bottom: (12.h + MediaQuery.of(context).padding.bottom),
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {},
              child: Obx(() {
                return AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: controller.isToolBarVisible.value ? 1.0 : 0.0,
                  child: Center(
                    child: SizedBox(
                      width: CallUISpec.bottomGroupWidth.w,
                      // 高度：顶排 62 + 下排 40（偏移 22 只影响 y，不叠加高度）
                      height:
                          (CallUISpec.topRowHeight +
                                  CallUISpec.lowerRowTopOffset +
                                  40)
                              .h,
                      child: SizedBox(
                        height:
                            (CallUISpec.topRowHeight +
                                    CallUISpec.lowerRowTopOffset +
                                    40)
                                .h,
                        child: Row(
                          spacing: 24.w,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            // 左侧快捷胶囊（底对齐）
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: _quickInputPill(controller),
                            ),
                            const Spacer(),
                            // 切相机（底对齐）
                            Align(
                              alignment: Alignment.bottomCenter,
                              child: _roundImageAction(
                                image:
                                    Assets.images.facetimeCameraSwitchOutline,
                                onTap: controller.switchCamera,
                              ),
                            ),
                            // 礼物（底对齐）
                            Align(
                              alignment: Alignment.bottomCenter,
                              child: _giftButton(
                                onTap: controller.openGiftSheet,
                              ),
                            ),
                            // 右侧：挂断 + 时长（一个列，底对齐；时长在按钮上方）
                            Stack(
                              alignment: AlignmentDirectional.topCenter,
                              clipBehavior: Clip.none,
                              children: [
                                Positioned(
                                  bottom: 44.w + 8.w,
                                  child: Obx(() {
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
                                        fontSize: CallUISpec.timeText.sp,
                                        height: 1.0,
                                      ),
                                    );
                                  }),
                                ),
                                _primaryHangup(
                                  onTap: controller.isHangupLoading.value
                                      ? null
                                      : controller.onHangup,
                                  loading: controller.isHangupLoading.value,
                                  size: CallUISpec.actionCircle,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          // 顶部/底部蒙层（全屏模式才显示）
          Obx(() {
            if (!controller.isFullMode.value) return const SizedBox.shrink();
            return IgnorePointer(
              child: Column(
                children: [
                  // 顶部渐隐
                  Container(
                    height: CallUISpec.topGradientHeight.h,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0x80000000), Colors.transparent],
                      ),
                    ),
                  ),
                  // 左侧礼物浮层区域（与聊天一致靠左显示）
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(start: 16.w),
                      child: Obx(() {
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
                    height: CallUISpec.bottomGradientHeight.h,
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
            );
          }),

          // 左下角公屏消息（持久列表，靠上于底部控制区）
          PositionedDirectional(
            start: 16,
            bottom:
                ((CallUISpec.topRowHeight + CallUISpec.lowerRowTopOffset + 40)
                    .h +
                12.h +
                MediaQuery.of(context).padding.bottom +
                8.h),
            child: Obx(() {
              final list = controller.publicMessagesRx.toList(growable: false);
              if (list.isEmpty) return const SizedBox.shrink();
              return CallPublicChatOverlay(
                messages: list,
                maxWidth: 280,
                maxHeight: 240,
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _quickInputPill(CallInCallLogic controller) {
    return GestureDetector(
      onTap: controller.toggleQuickBar,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            width: 105.w,
            height: 40.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            color: Colors.black.withValues(alpha: 0.4),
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
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      color: Colors.black,
      alignment: Alignment.center,
      child: Text(
        TranslationKeys.waitingOpponent.tr,
        style: const TextStyle(color: Colors.white54),
      ),
    );
  }

  Widget _miniPlaceholder() {
    return Container(color: Colors.black26);
  }

  // 已根据设计稿移除“上排状态按钮（麦克风/扬声器/摄像头）”，保留占位说明以便后续回滚。

  // 已替换为图片版本按钮，保留代码移除以避免未引用告警。

  Widget _primaryHangup({
    required VoidCallback? onTap,
    bool loading = false,
    double size = 48,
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
                    width: CallUISpec.actionCircle.w,
                    height: CallUISpec.actionCircle.w,
                    child: loading
                        ? Center(
                            child: SizedBox(
                              width: CallUISpec.actionIcon.w - 6.w,
                              height: CallUISpec.actionIcon.w - 6.w,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2.2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            ),
                          )
                        : Center(
                            child: Assets.images.facetimeCallEnd.image(
                              width: CallUISpec.actionIcon.w,
                              height: CallUISpec.actionIcon.w,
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

  Widget _roundImageAction({
    required AssetGenImage image,
    required VoidCallback onTap,
  }) {
    // 命中热区 48×48，圆底 40，图标 24
    return SizedBox(
      width: 48.w,
      height: 48.w,
      child: Center(
        child: Material(
          color: Colors.black45,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: CallUISpec.actionCircle.w,
              height: CallUISpec.actionCircle.w,
              child: Center(
                child: image.image(
                  width: CallUISpec.actionIcon.w,
                  height: CallUISpec.actionIcon.w,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _giftButton({required VoidCallback onTap}) {
    // 设计为 40 圆按钮，但礼物使用整图贴合视觉（若需小些可改为 36）
    return SizedBox(
      width: 48.w,
      height: 48.w,
      child: Center(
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
                width: CallUISpec.actionCircle.w,
                height: CallUISpec.actionCircle.w,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
