import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';

import 'call_overlay_controller.dart';
import 'runtime/pip_controller.dart';
import '../call/service/call_service.dart';
import '../call/domain/call_state.dart';
import '../../pages/call/call_ringing_logic.dart';
import '../../constants/app_colors.dart';
import '../../data/models/user_models.dart';
import '../../i18n/index.dart';
import '../../gen/assets.gen.dart';
import '../../pages/call/widgets/remote_canvas_view.dart';
import '../../pages/call/call_incall_logic.dart';
import '../../pages/call/call_ringing_view.dart';
import '../../pages/call/call_incall_view.dart';
import '../../widgets/app_image.dart';
import 'dart:ui' as ui;

/// 单容器通话表层（CallSurface）
/// - 始终存在于根部 Overlay 上（由 GlobalPipHost 放置），根据状态决定是否可见
/// - 小窗/全屏为同一个容器（AnimatedPositioned + AnimatedContainer）
/// - 拖拽仅左右吸附；点击空白小窗→全屏；全屏按钮→小窗
class CallSurface extends StatefulWidget {
  const CallSurface({super.key});

  @override
  State<CallSurface> createState() => _CallSurfaceState();
}

class _CallSurfaceState extends State<CallSurface>
    with TickerProviderStateMixin {
  // 小窗位置
  Offset? _offset;
  bool _dragging = false; // 拖拽中标记：避免 AnimatedPositioned 慢半拍

  @override
  Widget build(BuildContext context) {
    final overlay = CallUiOverlayController.to; // 全局 UI 状态
    final pip = InAppPipController.to; // 小窗大小与动画标记
    final service = CallService.to; // 通话状态

    return Obx(() {
      final state = overlay.state.value;
      final bool visible = state != CallUiOverlayState.hidden;
      if (!visible) return const SizedBox.shrink();
      // 根据通话浮层当前形态动态设置系统状态栏样式（仅通过 AnnotatedRegion 生效，避免重复设置）
      final bool isFullOverlay =
          state == CallUiOverlayState.ringingFull ||
          state == CallUiOverlayState.connecting ||
          state == CallUiOverlayState.inCallFull;

      // 目标矩形：小窗 or 全屏
      final Size screen = MediaQuery.of(context).size;
      final padding = MediaQuery.of(context).viewPadding;
      final double wMini = pip.floatingWidth.value.w;
      final double hMini = pip.floatingHeight.value.w;
      final EdgeInsets spacing = const EdgeInsets.all(
        16,
      ).copyWith(left: 16.w, right: 16.w, top: 16.w, bottom: 16.w);

      final bool toMini = state == CallUiOverlayState.pipMini;
      // 初次进入小窗：落位到右上，之后保持拖拽结果
      _offset ??= Offset(
        screen.width - wMini - spacing.right - padding.right,
        padding.top + spacing.top,
      );
      final Offset clamped = _clamp(
        _offset!,
        screen,
        padding,
        spacing,
        wMini,
        hMini,
      );

      final double left = toMini ? clamped.dx : 0;
      final double top = toMini ? clamped.dy : 0;
      final double width = toMini ? wMini : screen.width;
      final double height = toMini ? hMini : screen.height;

      final BorderRadius radius = BorderRadius.circular(toMini ? 12.r : 0);

      // 根据通话状态渲染内容（避免重复，尽量复用现有视图）
      final CallState callState = service.state;
      // 确保对应逻辑已注册（避免直接渲染 GetView 时未注册抛错）
      if (callState == CallState.ringingIncoming ||
          callState == CallState.ringingOutgoing) {
        if (!Get.isRegistered<CallRingingLogic>()) {
          // 通话逻辑与页面路由解耦：使用 permanent，生命周期由 CallService 手动收尾。
          Get.put<CallRingingLogic>(CallRingingLogic(), permanent: true);
        }
      } else if (callState == CallState.connecting ||
          callState == CallState.inCall) {
        if (!Get.isRegistered<CallInCallLogic>()) {
          Get.put<CallInCallLogic>(CallInCallLogic(), permanent: true);
        }
      }
      Widget content;
      // 确保在连接中/通话中阶段已绑定远端画布（避免首次进入不显示）
      if ((callState == CallState.connecting ||
              callState == CallState.inCall) &&
          Get.isRegistered<CallInCallLogic>()) {
        final l = Get.find<CallInCallLogic>();
        if (l.remoteCanvasWidget == null) {
          // 只在未绑定时尝试一次，避免频繁重绑
          // 使用 full 作为统一宿主，避免 host 切换引发的黑屏
          // ignore: discarded_futures
          l.attachRemoteTo(CanvasHost.full);
        }
      }

      if (toMini) {
        content = Obx(() {
          final rs = service.state;
          final bool pendingAccept = Get.isRegistered<CallRingingLogic>()
              ? (Get.find<CallRingingLogic>().isAcceptLoading.value)
              : false;
          // 主体内容（来电/呼叫小窗 或 通话小窗视频）
          final Widget body =
              (rs == CallState.ringingIncoming ||
                  rs == CallState.ringingOutgoing ||
                  (rs == CallState.connecting && pendingAccept))
              ? _RingingMini(
                  forceIncomingActions:
                      (rs == CallState.connecting && pendingAccept),
                )
              : ClipRRect(
                  borderRadius: radius,
                  child: const IgnorePointer(
                    ignoring: true,
                    child: RemoteCanvasView(host: CanvasHost.full),
                  ),
                );

          // 左上角：退出小窗（回全屏）按钮
          return Stack(
            fit: StackFit.expand,
            children: [
              body,
              Positioned(
                left: 0,
                top: 0,
                child: SizedBox(
                  width: 60.w,
                  height: 60.w,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        // 回全屏：根据当前业务状态决定全屏呈现的页面
                        final s = service.state;
                        final target = s == CallState.inCall
                            ? CallUiOverlayState.inCallFull
                            : (s == CallState.connecting
                                  ? CallUiOverlayState.connecting
                                  : CallUiOverlayState.ringingFull);
                        CallUiOverlayController.to.setFullStateHint(target);
                        CallUiOverlayController.to.state.value = target;
                      },
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: EdgeInsets.all(8.w),
                          child: AppImage.asset(
                            name: Assets.images.facetimePipExitOutline.path,
                            width: 20.w,
                            height: 20.w,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        });
      } else {
        // 全屏：底层渲染远端画面，上层叠加通话 UI（不再由 CallInCallContent 渲染远端画布）
        final overlay =
            (callState == CallState.ringingIncoming ||
                callState == CallState.ringingOutgoing)
            ? const CallRingingView()
            : const CallInCallContent(externalRemote: true);
        content = Stack(
          fit: StackFit.expand,
          children: [
            const IgnorePointer(
              ignoring: true,
              child: RemoteCanvasView(host: CanvasHost.full),
            ),
            overlay,
          ],
        );
      }

      // 方案B：保留过渡动效；拖拽过程中禁用动画，避免“跟手延迟”
      final Duration posDur = (toMini && _dragging)
          ? Duration.zero
          : const Duration(milliseconds: 200);
      final Duration sizeDur = (toMini && _dragging)
          ? Duration.zero
          : const Duration(milliseconds: 200);
      final SystemUiOverlayStyle style = isFullOverlay
          ? const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            )
          : const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            );

      return AnimatedPositioned(
        duration: posDur,
        curve: Curves.easeOutCubic,
        left: left,
        top: top,
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: style,
          child: AnimatedContainer(
            duration: sizeDur,
            curve: Curves.easeOutCubic,
            width: width,
            height: height,
            child: ClipRRect(
              borderRadius: radius,
              child: GestureDetector(
                // 使用 opaque 确保小窗区域的手势优先于底层页面（修复：竖直拖动被底层 ScrollView 抢占）
                behavior: HitTestBehavior.opaque,
                onPanDown: toMini ? (_) {} : null,
                // 小窗时可拖拽，左右侧吸附
                onPanStart: toMini
                    ? (_) => setState(() {
                        _dragging = true;
                        _offset = clamped;
                      })
                    : null,
                onPanUpdate: toMini
                    ? (d) => setState(() {
                        _offset = _clamp(
                          _offset! + d.delta,
                          screen,
                          padding,
                          spacing,
                          wMini,
                          hMini,
                        );
                      })
                    : null,
                onPanEnd: toMini
                    ? (_) {
                        final minX = spacing.left + padding.left;
                        final maxX =
                            screen.width -
                            wMini -
                            spacing.right -
                            padding.right;
                        final centerX = _offset!.dx + wMini / 2;
                        setState(() {
                          _dragging = false; // 结束拖拽，恢复动画用于吸附过渡
                          _offset = Offset(
                            centerX < screen.width / 2 ? minX : maxX,
                            _offset!.dy,
                          );
                        });
                      }
                    : null,
                onTap: toMini
                    ? () {
                        // 小窗→全屏（同体放大）
                        CallUiOverlayController.to.setFullStateHint(
                          service.state == CallState.inCall
                              ? CallUiOverlayState.inCallFull
                              : service.state == CallState.connecting
                              ? CallUiOverlayState.connecting
                              : CallUiOverlayState.ringingFull,
                        );
                        overlay.state.value = CallUiOverlayState
                            .inCallFull; // 或 ringingFull/connecting（已在上面设定 hint）
                      }
                    : null,
                child: content,
              ),
            ),
          ),
        ),
      );
    });
  }

  Offset _clamp(
    Offset o,
    Size screen,
    EdgeInsets pad,
    EdgeInsets sp,
    double w,
    double h,
  ) {
    final double minX = sp.left + pad.left;
    final double maxX = screen.width - w - sp.right - pad.right;
    final double minY = sp.top + pad.top;
    final double maxY = screen.height - h - sp.bottom - pad.bottom;
    return Offset(o.dx.clamp(minX, maxX), o.dy.clamp(minY, maxY));
  }
}

/// 小窗 - 来电简化 UI（头像/昵称/接听/挂断）
class _RingingMini extends StatelessWidget {
  const _RingingMini({this.forceIncomingActions = false});
  final bool forceIncomingActions;
  @override
  Widget build(BuildContext context) {
    final s = CallService.to.current;
    final isIncoming = CallService.to.state == CallState.ringingIncoming;
    final showIncomingActions = isIncoming || forceIncomingActions;
    final showIncomingInfo =
        isIncoming || forceIncomingActions; // 来电或接听中：展示性别+年龄；呼叫中：展示提示文案
    final peer = CallService.to.peerUser;
    final String avatar = (() {
      final p = peer?.portrait;
      if (p != null && p.trim().isNotEmpty) return p;
      return s?.peerAvatar ?? '';
    })();
    final String nick = (() {
      final n = peer?.nick;
      if (n != null && n.trim().isNotEmpty) return n.trim();
      return s?.peerNickname ?? '';
    })();
    final Gender? gender = peer?.gender;
    final int age = (peer?.age ?? 0).toInt();
    return Stack(
      fit: StackFit.expand,
      children: [
        if (avatar.isNotEmpty)
          AppImage.network(
            url: avatar,
            fit: BoxFit.cover,
            loadStateChanged: (state) {
              if (state.extendedImageLoadState == LoadState.completed) {
                // 为避免高斯模糊在边缘取样不足出现未模糊的边带，先略微放大再模糊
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
              // 加载中/失败：渐变兜底，避免黑屏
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
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 36.w,
                backgroundImage: avatar.isNotEmpty
                    ? ExtendedNetworkImageProvider(avatar, cache: true)
                    : null,
              ),
              SizedBox(height: 8.w),
              // 昵称（左右各 8.w 间距，单行省略）
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: Text(
                  nick,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.white, fontSize: 12.sp),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 3.w),
              // 来电：展示性别文本 + 年龄；呼叫：展示“拨打中，请稍后...”
              showIncomingInfo
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (gender != null) ...[
                          Text(
                            gender.label,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10.sp,
                            ),
                          ),
                          SizedBox(width: 4.w),
                        ],
                        if (age > 0)
                          Text(
                            '$age',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10.sp,
                            ),
                          )
                        else
                          const SizedBox.shrink(),
                      ],
                    )
                  : Text(
                      TranslationKeys.callCalling.tr,
                      style: TextStyle(color: Colors.white70, fontSize: 11.sp),
                    ),
              SizedBox(height: 14.w),
              if (showIncomingActions)
                _IncomingMiniActions()
              else
                const SizedBox.shrink(),
            ],
          ),
        ),
      ],
    );
  }
}

/// 来电小窗按钮（带加载态）
class _IncomingMiniActions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<CallRingingLogic>()) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _btn(
            color: AppColor.dangerColorDanger.color,
            icon: Icons.call_end,
            iconWidget: AppImage.asset(
              name: Assets.images.facetimeCallEnd.path,
              width: 24.w,
              height: 24.w,
              fit: BoxFit.contain,
            ),
            boxWidth: 40.w,
            boxHeight: 40.w,
            loading: false,
            onTap: () async {
              await CallService.to.rejectIncoming();
            },
          ),
          _btn(
            color: Colors.greenAccent.shade400,
            icon: Icons.call,
            iconWidget: AppImage.asset(
              name: Assets.images.facetimeVideoOnFilled.path,
              width: 24.w,
              height: 24.w,
              fit: BoxFit.contain,
            ),
            boxWidth: 52.w,
            boxHeight: 40.w,
            loading: false,
            onTap: () async {
              await CallService.to.answerIncoming(accepted: true);
            },
          ),
        ],
      );
    }
    final logic = Get.find<CallRingingLogic>();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Obx(() {
          final loading = logic.isHangupLoading.value;
          final disabling = loading || logic.isAcceptLoading.value;
          return _btn(
            color: AppColor.dangerColorDanger.color,
            icon: Icons.call_end,
            iconWidget: AppImage.asset(
              name: Assets.images.facetimeCallEnd.path,
              width: 24.w,
              height: 24.w,
              fit: BoxFit.contain,
            ),
            boxWidth: 40.w,
            boxHeight: 40.w,
            loading: loading,
            onTap: disabling ? null : () => logic.onRejectOrHangup(),
          );
        }),
        Obx(() {
          final loading = logic.isAcceptLoading.value;
          final disabling = loading || logic.isHangupLoading.value;
          return _btn(
            color: Colors.greenAccent.shade400,
            icon: Icons.call,
            iconWidget: AppImage.asset(
              name: Assets.images.facetimeVideoOnFilled.path,
              width: 24.w,
              height: 24.w,
              fit: BoxFit.contain,
            ),
            boxWidth: 52.w,
            boxHeight: 40.w,
            loading: loading,
            onTap: disabling ? null : () => logic.onAccept(),
          );
        }),
      ],
    );
  }

  Widget _btn({
    required Color color,
    required IconData icon,
    Widget? iconWidget,
    required bool loading,
    required VoidCallback? onTap,
    double? boxWidth,
    double? boxHeight,
  }) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(20.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: SizedBox(
          width: boxWidth ?? 52.w,
          height: boxHeight ?? 40.w,
          child: Center(
            child: loading
                ? SizedBox(
                    width: 16.w,
                    height: 16.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.w,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                  )
                : (iconWidget ?? Icon(icon, color: Colors.white, size: 18.sp)),
          ),
        ),
      ),
    );
  }
}
