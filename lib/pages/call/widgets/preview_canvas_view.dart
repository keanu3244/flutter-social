import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui' as ui;

import '../call_incall_logic.dart';
import '../../../features/call/service/call_service.dart';
import '../../../services/user_service.dart';
import '../../../i18n/translation_keys.dart';
import '../../../constants/app_colors.dart';
import '../../../widgets/app_image.dart';

class PreviewCanvasView extends StatefulWidget {
  final CanvasHost host;
  const PreviewCanvasView({super.key, required this.host});

  @override
  State<PreviewCanvasView> createState() => _PreviewCanvasViewState();
}

class _PreviewCanvasViewState extends State<PreviewCanvasView> {
  @override
  void initState() {
    super.initState();
    _attach();
  }

  @override
  void didUpdateWidget(covariant PreviewCanvasView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.host != widget.host) {
      _attach();
    }
  }

  Future<void> _attach() async {
    final logic = Get.find<CallInCallLogic>();
    await logic.attachPreviewTo(widget.host);
  }

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<CallInCallLogic>();
    return Obx(() {
      logic.previewCanvasTick.value;
      final bool cameraOn = CallService.to.cameraPreferredOn.value;
      if (!cameraOn) {
        return _buildCameraOffPlaceholder();
      }
      if (widget.host == CanvasHost.full && logic.previewCanvasWidget != null) {
        return logic.previewCanvasWidget!;
      }
      return const SizedBox.shrink();
    });
  }

  Widget _buildCameraOffPlaceholder() {
    final String avatar = (UserService.to.userInfo?.portrait ?? '').trim();
    return Stack(
      fit: StackFit.expand,
      children: [
        // 背景：自己的头像高斯模糊
        if (avatar.isNotEmpty)
          AppImage.network(
            url: avatar,
            fit: BoxFit.cover,
            loadStateChanged: (state) {
              if (state.extendedImageLoadState == LoadState.completed) {
                return ClipRect(
                  child: ImageFiltered(
                    imageFilter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                    child: Transform.scale(
                      scale: 1.08,
                      alignment: Alignment.center,
                      child: state.completedWidget,
                    ),
                  ),
                );
              }
              return const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF202020), Color(0xFF000000)],
                  ),
                ),
              );
            },
          )
        else
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF202020), Color(0xFF000000)],
              ),
            ),
          ),
        Container(color: const Color(0x33000000)),
        // 中心：头像 + 文案
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 20.w, // 直径 40.w（按需求）
                backgroundColor: Colors.white24,
                backgroundImage: avatar.isNotEmpty
                    ? ExtendedNetworkImageProvider(avatar, cache: true)
                    : null,
              ),
              SizedBox(height: 8.w),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: Text(
                  TranslationKeys.callCameraOffHint.tr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColor.textColorText2.color,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
