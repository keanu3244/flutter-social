import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import '../../constants/app_colors.dart';
import '../../widgets/keep_alive_wrapper.dart';
import '../../widgets/rtl_mirror.dart';
import '../../features/call/service/call_service.dart';
import '../../features/call/domain/call_state.dart';
import 'call_ringing_logic.dart';
import '../../features/pip/pip_service.dart';
import '../../features/pip/call_overlay_controller.dart';
import '../../gen/assets.gen.dart';

class CallRingingView extends GetView<CallRingingLogic> {
  const CallRingingView({super.key});

  @override
  Widget build(BuildContext context) {
    final CallService service = controller.service;
    return KeepAliveWrapper(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            fit: StackFit.expand,
            children: [
              Obx(() {
                final ses = service.current;
                final avatar = ses?.peerAvatar ?? '';
                if (avatar.isEmpty) return const SizedBox.shrink();
                return ExtendedImage(
                  image: ExtendedNetworkImageProvider(avatar, cache: true),
                  fit: BoxFit.cover,
                );
              }),
              Container(color: AppColor.opacityColorBlack50.color),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    children: [
                      SizedBox(height: 48.h),
                      Obx(() {
                        final ses = service.current;
                        final nick = ses?.peerNickname ?? '';
                        final avatar = ses?.peerAvatar ?? '';
                        return _buildHeader(avatar, nick, service.state);
                      }),
                      const Spacer(),
                      _buildControls(controller),
                      SizedBox(height: 16.h),
                      Obx(() {
                        final ses = service.current;
                        final price = ses?.costUnit ?? 0;
                        return _buildPrice(price);
                      }),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: MediaQuery.of(context).padding.top + 8.h,
                left: 12.w,
                child: SafeArea(
                  minimum: EdgeInsets.only(top: 4.h),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        CallPipService.to.present();
                        CallUiOverlayController.to.toPipMini();
                      },
                      borderRadius: BorderRadius.circular(16.r),
                      child: Padding(
                        padding: EdgeInsets.all(8.w),
                        child: Assets.images.facetimePipEnterOutline.image(
                          width: 24.w,
                          height: 24.w,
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
    );
  }

  Widget _buildHeader(String avatar, String nickname, CallState state) {
    return Column(
      children: [
        CircleAvatar(
          radius: 44.r,
          backgroundColor: Colors.white24,
          backgroundImage:
              avatar.isNotEmpty ? ExtendedNetworkImageProvider(avatar, cache: true) : null,
        ),
        SizedBox(height: 12.h),
        Text(
          nickname,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        if (state == CallState.ringingOutgoing) ...[
          SizedBox(height: 6.h),
          Text(
            TranslationKeys.callCalling.tr,
            style: TextStyle(fontSize: 14.sp, color: Colors.white70),
          ),
        ],
      ],
    );
  }

  Widget _buildControls(CallRingingLogic logic) {
    final CallService service = logic.service;
    final bool isIncoming = service.state == CallState.ringingIncoming;
    final bool cameraOn = service.current?.cameraOnPreferred ?? true;
    final List<Widget> buttons = [];

    if (isIncoming) {
      // 来电：仅显示【挂断】【接听】（从左到右：挂断在左，接听在右）
      buttons.add(Obx(() => _roundAction(
            icon: Icons.call_end,
            label: TranslationKeys.callHangup.tr,
            color: AppColor.dangerColorDanger.color,
            onTap: (logic.isHangupLoading.value || logic.isAcceptLoading.value)
                ? null
                : logic.onRejectOrHangup,
            loading: logic.isHangupLoading.value,
          )));
      buttons.add(SizedBox(width: 20.w));

      buttons.add(Obx(() => _roundAction(
            icon: Icons.call,
            label: TranslationKeys.callAccept.tr,
            color: Colors.greenAccent.shade400,
            onTap: (logic.isAcceptLoading.value || logic.isHangupLoading.value)
                ? null
                : logic.onAccept,
            loading: logic.isAcceptLoading.value,
          )));
    } else {
      // 我方呼出：显示【挂断】【摄像头】
      buttons.add(Obx(() => _roundAction(
            icon: Icons.call_end,
            label: TranslationKeys.callHangup.tr,
            color: AppColor.dangerColorDanger.color,
            onTap: logic.isHangupLoading.value
                ? null
                : logic.onRejectOrHangup,
            loading: logic.isHangupLoading.value,
          )));
      buttons.add(SizedBox(width: 20.w));

      buttons.add(_roundAction(
        icon: cameraOn ? Icons.videocam : Icons.videocam_off,
        label: TranslationKeys.callCamera.tr,
        color: Colors.white24,
        onTap: logic.onToggleCamera,
        iconColor: Colors.white,
        textColor: Colors.white,
      ));
    }

    return RtlMirror(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: buttons,
      ),
    );
  }

  Widget _roundAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback? onTap,
    Color? iconColor,
    Color? textColor,
    bool loading = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: onTap == null ? color.withValues(alpha: 0.6) : color,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 64.r,
              height: 64.r,
              child: loading
                  ? Center(
                      child: SizedBox(
                        width: 22.r,
                        height: 22.r,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2.w,
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                    )
                  : Icon(icon, size: 28.r, color: iconColor ?? Colors.white),
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: textColor ?? Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildPrice(int price) {
    return Text(
      TranslationKeys.callVideoPrice.trParams({'price': price.toString()}),
      style: TextStyle(fontSize: 13.sp, color: Colors.white70),
    );
  }
}
