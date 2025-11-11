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
import '../../data/models/user_models.dart';
import '../../gen/assets.gen.dart';
import 'call_ringing_logic.dart';
import '../../features/pip/pip_service.dart';
import '../../features/pip/call_overlay_controller.dart';
import '../../features/pip/runtime/pip_controller.dart';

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
                final avatarSes = ses?.peerAvatar ?? '';
                final avatarUser = service.peerUser?.portrait ?? '';
                final bg = avatarSes.isNotEmpty ? avatarSes : avatarUser;
                if (bg.isEmpty) {
                  return const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF202020), Color(0xFF000000)],
                      ),
                    ),
                  );
                }
                return ExtendedImage(
                  image: ExtendedNetworkImageProvider(bg, cache: true),
                  fit: BoxFit.cover,
                );
              }),
              Container(color: AppColor.opacityColorBlack50.color),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    children: [
                      SizedBox(height: 84.h),
                      _buildHeader(service),
                      const Spacer(),
                      _buildControls(controller),
                      SizedBox(height: 84.h),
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
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      // 异步刷新资料，避免阻塞切小窗动画
                      CallService.to.refreshPeerInfo();
                      try {
                        InAppPipController.to.beginShrinkToMini();
                      } catch (_) {}
                      CallUiOverlayController.to.toPipMini();
                      CallPipService.to.present();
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(CallService service) {
    return StreamBuilder(
      stream: service.watchPeerUser(),
      builder: (context, snapshot) {
        final ses = service.current;
        final user = snapshot.data ?? service.peerUser;
        final String avatar = (user != null && user.portrait.isNotEmpty)
            ? user.portrait
            : (ses?.peerAvatar ?? '');
        final String nickname = (user != null && user.nick.trim().isNotEmpty)
            ? user.nick.trim()
            : (ses?.peerNickname ?? '');
        final Gender? gender = user?.gender;
        final int age = (user?.age ?? 0).toInt();

        final bool isIncoming = service.state == CallState.ringingIncoming;
        return Column(
          children: [
            CircleAvatar(
              radius: 44.r,
              backgroundColor: Colors.white24,
              backgroundImage: avatar.isNotEmpty
                  ? ExtendedNetworkImageProvider(avatar, cache: true)
                  : null,
            ),
            SizedBox(height: 12.h),
            Text(
              nickname,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 6.h),
            isIncoming
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (gender != null) ...[
                        Text(
                          gender.label,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                          ),
                        ),
                        SizedBox(width: 6.w),
                      ],
                      if (age > 0)
                        Text(
                          '$age',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                          ),
                        )
                      else
                        const SizedBox.shrink(),
                    ],
                  )
                : Text(
                    TranslationKeys.callCalling.tr,
                    style: TextStyle(color: Colors.white70, fontSize: 14.sp),
                  ),
          ],
        );
      },
    );
  }

  Widget _buildControls(CallRingingLogic logic) {
    final CallService service = logic.service;
    final bool isIncoming = service.state == CallState.ringingIncoming;
    final List<Widget> buttons = [];

    if (isIncoming) {
      // 来电：仅显示【挂断】【接听】（从左到右：挂断在左，接听在右）
      buttons.add(
        Obx(
          () => _roundActionImage(
            iconWidget: Assets.images.facetimeCallEnd.image(
              width: 36.w,
              height: 36.w,
              fit: BoxFit.contain,
            ),
            label: TranslationKeys.callHangup.tr,
            color: AppColor.dangerColorDanger.color,
            onTap: (logic.isHangupLoading.value || logic.isAcceptLoading.value)
                ? null
                : logic.onRejectOrHangup,
            loading: logic.isHangupLoading.value,
            textColor: Colors.white,
          ),
        ),
      );
      buttons.add(SizedBox(width: 88.w));

      buttons.add(
        Obx(
          () => _roundActionImage(
            iconWidget: Assets.images.facetimeVideoOnFilled.image(
              width: 36.w,
              height: 36.w,
              fit: BoxFit.contain,
            ),
            label: TranslationKeys.callAccept.tr,
            color: Colors.greenAccent.shade400,
            onTap: (logic.isAcceptLoading.value || logic.isHangupLoading.value)
                ? null
                : logic.onAccept,
            loading: logic.isAcceptLoading.value,
            textColor: Colors.white,
          ),
        ),
      );
    } else {
      // 我方呼出：显示【挂断】【摄像头】
      buttons.add(
        Obx(
          () => _roundActionImage(
            iconWidget: Assets.images.facetimeCallEnd.image(
              width: 36.w,
              height: 36.w,
              fit: BoxFit.contain,
            ),
            label: TranslationKeys.callHangup.tr,
            color: AppColor.dangerColorDanger.color,
            onTap: logic.isHangupLoading.value ? null : logic.onRejectOrHangup,
            loading: logic.isHangupLoading.value,
            textColor: Colors.white,
          ),
        ),
      );
      buttons.add(SizedBox(width: 88.w));

      // 摄像头开关：改用项目资产图标，并与逻辑层偏好联动
      buttons.add(
        Obx(() {
          final bool on = CallService.to.cameraPreferredOn.value;
          final Widget iconWidget = on
              ? Assets.images.facetimeVideoOnOutline.image(
                  width: 36.w, height: 36.w, fit: BoxFit.contain)
              : Assets.images.facetimeVideoOffOutline.image(
                  width: 36.w, height: 36.w, fit: BoxFit.contain);
          return _roundActionImage(
            iconWidget: iconWidget,
            label: on
                ? TranslationKeys.callCameraOn.tr
                : TranslationKeys.callCameraOff.tr,
            color: Colors.white24,
            onTap: logic.onToggleCamera,
            textColor: Colors.white,
          );
        }),
      );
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
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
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
          style: TextStyle(fontSize: 12.sp, color: textColor ?? Colors.white),
        ),
      ],
    );
  }

  /// 与 _roundAction 一致的外观，但允许自定义图标 Widget（用于资产图片）
  Widget _roundActionImage({
    required Widget iconWidget,
    required String label,
    required Color color,
    required VoidCallback? onTap,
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
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      ),
                    )
                  : Center(child: iconWidget),
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          label,
          style: TextStyle(fontSize: 12.sp, color: textColor ?? Colors.white),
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
