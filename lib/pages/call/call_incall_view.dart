import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import '../../constants/app_colors.dart';
import '../../features/call/service/call_service.dart';
import 'call_incall_logic.dart';
import '../chat/chat_state.dart';
import '../chat/widgets/chat_gift_float_overlay.dart';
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
              final Widget content = controller.playViewWidget.value ?? _placeholder();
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
              final double defaultLeft = screen.width - w - CallUISpec.previewRightSpacing.w;
              final double defaultTop = MediaQuery.of(context).padding.top + CallUISpec.previewTopSpacing.h;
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
                      borderRadius: BorderRadius.circular(CallUISpec.previewRadius.r),
                      child: Obx(() {
                        final pv = controller.previewViewWidget.value;
                        // 关闭摄像头或预览未就绪时，使用本人头像占位
                        if (!controller.isCameraOn.value || pv == null) {
                          final selfAvatar = UserService.to.userInfo?.portrait ?? '';
                          if (selfAvatar.isNotEmpty) {
                            return Image.network(selfAvatar, fit: BoxFit.cover);
                          }
                          return _miniPlaceholder();
                        }
                        return DecoratedBox(
                          decoration: BoxDecoration(boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            )
                          ]),
                          child: IgnorePointer(ignoring: true, child: pv),
                        );
                      }),
                    ),
                  ),
                ),
              );
            }),

            // 顶部信息栏：全屏时显示“切换全屏/小窗 + 提示 + 余额/充值”
            Positioned(
              top: MediaQuery.of(context).padding.top + CallUISpec.topBarExtraTop.h,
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
                  child: Row(children: [
                  // 左侧提示（图标 + 文案）
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: CallUISpec.tipIconBoxSize.w,
                          height: CallUISpec.tipIconBoxSize.w,
                          decoration: BoxDecoration(
                            color: Colors.black45,
                            borderRadius: BorderRadius.circular(CallUISpec.tipIconRadius.r),
                          ),
                          alignment: Alignment.center,
                          child: Icon(Icons.campaign, color: Colors.white, size: 14.sp),
                        ),
                        SizedBox(width: CallUISpec.tipSpacing.w),
                        Expanded(
                          child: Text(
                            tip.isNotEmpty ? tip : TranslationKeys.preparing.tr,
                            style: TextStyle(color: Colors.white, fontSize: CallUISpec.tipTextSize.sp),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 余额充值胶囊
                  InkWell(
                    onTap: () => AppRoute.coinStore.toNamed(),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: CallUISpec.walletCapsuleHPadding.w,
                        vertical: CallUISpec.walletCapsuleVPadding.h,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(CallUISpec.walletCapsuleRadius.r),
                        gradient: LinearGradient(
                          colors: CallUISpec.walletCapsuleGradient,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.monetization_on, color: Colors.white, size: CallUISpec.walletIconSize.sp),
                          SizedBox(width: 4.w),
                          Text(walletGold, style: TextStyle(color: Colors.white, fontSize: CallUISpec.walletTextSize.sp)),
                          SizedBox(width: 6.w),
                          Container(width: 1.w, height: CallUISpec.walletDividerHeight.h, color: Colors.white.withValues(alpha: CallUISpec.walletDividerAlpha)),
                          SizedBox(width: 6.w),
                          Text(TranslationKeys.recharge.tr,
                              style: TextStyle(color: Colors.white, fontSize: CallUISpec.walletTextSize.sp)),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  // 全屏/小窗切换
                  IconButton(
                    onPressed: controller.toggleMode,
                    icon: Icon(
                      controller.isFullMode.value ? Icons.fullscreen_exit : Icons.fullscreen,
                      color: Colors.white,
                      size: 22.sp,
                    ),
                  ),
                  ]),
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
                  child: Text('$mm:$ss', style: TextStyle(color: Colors.white, fontSize: 12.sp)),
                );
              }),
            ),

            // 底部控制区（两行）：第一行状态按钮（麦克风/扬声器/摄像头），第二行：切相机 / 挂断 / 礼物 + 计时
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {},
                child: Obx(() {
                  return AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: controller.isToolBarVisible.value ? 1.0 : 0.0,
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).padding.bottom + 16.h,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                        // 第一行：麦克风/扬声器/摄像头（暗色圆形 + 状态文案）
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _statusActionImg(
                              icon: controller.isMicrophoneOn.value
                                  ? Assets.images.facetimeMicOnOutline
                                  : Assets.images.facetimeMicOffOutline,
                              label: controller.isMicrophoneOn.value
                                  ? TranslationKeys.callMicOn.tr
                                  : TranslationKeys.callMicOff.tr,
                              onTap: controller.toggleMicrophone,
                            ),
                            SizedBox(width: 28.w),
                            _statusActionImg(
                              icon: controller.isSpeakerOn.value
                                  ? Assets.images.facetimeVolumeOnOutline
                                  : Assets.images.facetimeVolumeOffOutline,
                              label: controller.isSpeakerOn.value
                                  ? TranslationKeys.callSpeakerOn.tr
                                  : TranslationKeys.callSpeakerOff.tr,
                              onTap: controller.toggleSpeaker,
                            ),
                            SizedBox(width: 28.w),
                            _statusActionImg(
                              icon: controller.isCameraOn.value
                                  ? Assets.images.facetimeVideoOnOutline
                                  : Assets.images.facetimeVideoOffOutline,
                              label: controller.isCameraOn.value
                                  ? TranslationKeys.callCameraOn.tr
                                  : TranslationKeys.callCameraOff.tr,
                              onTap: controller.toggleCamera,
                            ),
                          ],
                        ),
                        SizedBox(height: 22.h),
                        // 第二行：切换摄像头 / 挂断（大）/ 礼物
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _roundImageAction(
                              image: Assets.images.facetimeCameraSwitchOutline,
                              onTap: controller.switchCamera,
                            ),
                            SizedBox(width: CallUISpec.actionSpacing.w),
                            _primaryHangup(
                              onTap: controller.isHangupLoading.value ? null : controller.onHangup,
                              loading: controller.isHangupLoading.value,
                            ),
                            SizedBox(width: CallUISpec.actionSpacing.w),
                            _giftButton(onTap: controller.openGiftSheet),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        // 通话时长（居中，位于挂断键下方）
                        Obx(() {
                          final seconds = controller.callSeconds.value;
                          final mm = (seconds ~/ 60).toString().padLeft(2, '0');
                          final ss = (seconds % 60).toString().padLeft(2, '0');
                          return Text('$mm : $ss', style: TextStyle(color: Colors.white, fontSize: 12.sp));
                        }),
                        ],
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
                          final List<ChatGiftFloatData> bubbles =
                              controller.giftFloatBubbles.toList(growable: false);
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
          ],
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

  Widget _statusActionImg({
    required AssetGenImage icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: Colors.black45,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 40.w,
              height: 40.w,
              child: icon.image(width: 24.w, height: 24.w, fit: BoxFit.contain),
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Text(label, style: TextStyle(color: Colors.white, fontSize: 12.sp)),
      ],
    );
  }

  // 已替换为图片版本按钮，保留代码移除以避免未引用告警。

  Widget _primaryHangup({required VoidCallback? onTap, bool loading = false}) {
    final List<Color> colors = [
      AppColor.themeColorSecondary.color,
      AppColor.dangerColorDanger.color,
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        DecoratedBox(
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
                width: 52.w,
                height: 52.w,
                child: loading
                    ? Center(
                        child: SizedBox(
                          width: 18.w,
                          height: 18.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2.2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        ),
                      )
                    : Assets.images.facetimeCallEnd.image(
                        width: 24.w,
                        height: 24.w,
                        fit: BoxFit.contain,
                      ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _roundImageAction({required AssetGenImage image, required VoidCallback onTap}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: Colors.black45,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 52.w,
              height: 52.w,
              child: Center(
                child: image.image(width: 24.w, height: 24.w, fit: BoxFit.contain),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _giftButton({required VoidCallback onTap}) {
    return SizedBox(
      width: 52.w,
      height: 52.w,
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Ink(
            decoration: const BoxDecoration(shape: BoxShape.circle),
            child: Center(
              child: Assets.images.giftBtn.image(
                width: 52.w,
                height: 52.w,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
