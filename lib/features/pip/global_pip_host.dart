import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zego_express_engine/zego_express_engine.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../features/call/service/call_service.dart';
import '../../features/call/domain/call_state.dart';
import '../../features/pip/pip_service.dart';
import '../../features/pip/call_overlay_controller.dart';
import '../../constants/app_colors.dart';
import '../../pages/call/call_incall_logic.dart';
import '../../pages/call/call_ringing_logic.dart';
import '../../pages/call/call_ringing_view.dart';
import '../../pages/call/call_incall_view.dart';
import '../../pages/call/widgets/remote_canvas_view.dart';
import 'package:extended_image/extended_image.dart';
import 'package:pip_view/pip_view.dart';
// import '../../routes/app_routes.dart';

/// 全局 PIP 宿主：包裹整个 App 的 Navigator，确保页面跳转不影响小窗显示。
class GlobalPipHost extends StatelessWidget {
  const GlobalPipHost({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final CallPipService svc = CallPipService.to;
    return Obx(() {
      final bool floating = svc.isActive.value;
      final overlayState = CallUiOverlayController.to.state.value;
      final showFullOverlay = overlayState == CallUiOverlayState.ringingFull ||
          overlayState == CallUiOverlayState.inCallFull ||
          overlayState == CallUiOverlayState.connecting;
      return Stack(
        children: [
          RawPIPView(
            initialCorner: PIPViewCorner.topRight,
            floatingWidth: 124.w,
            floatingHeight: 220.h,
            avoidKeyboard: true,
            topWidget: floating ? const _PipMini() : null,
            bottomWidget: child,
            onTapTopWidget: floating
                ? () {
                    // 小窗点击：回到进入小窗前的全屏来源（呼叫/连接中/通话）
                    svc.dismiss();
                    CallUiOverlayController.to.backFromPip();
                  }
                : null,
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 240),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              final fade = FadeTransition(opacity: animation, child: child);
              return ScaleTransition(
                scale: Tween<double>(begin: 0.96, end: 1.0).animate(animation),
                child: fade,
              );
            },
            child: showFullOverlay
                ? PopScope(
                    key: ValueKey(overlayState),
                    canPop: false,
                    onPopInvokedWithResult: (didPop, result) {
                      // Android 物理返回：先退到小窗，不关闭通话
                      svc.present();
                      CallUiOverlayController.to.toPipMini();
                    },
                    child: _FullScreenCallOverlay(state: overlayState),
                  )
                : const SizedBox.shrink(key: ValueKey('hidden')),
          ),
        ],
      );
    });
  }
}

class _FullScreenCallOverlay extends StatelessWidget {
  const _FullScreenCallOverlay({required this.state});
  final CallUiOverlayState state;

  @override
  Widget build(BuildContext context) {
    Widget content;
    // 确保对应逻辑已注册（避免通过路由 Binding 注入的依赖缺失）
    switch (state) {
      case CallUiOverlayState.ringingFull:
        if (!Get.isRegistered<CallRingingLogic>()) {
          Get.put<CallRingingLogic>(CallRingingLogic());
        }
        break;
      case CallUiOverlayState.inCallFull:
      case CallUiOverlayState.connecting:
        if (!Get.isRegistered<CallInCallLogic>()) {
          Get.put<CallInCallLogic>(CallInCallLogic());
        }
        break;
      default:
        break;
    }
    switch (state) {
      case CallUiOverlayState.ringingFull:
        content = const CallRingingView();
        break;
      case CallUiOverlayState.inCallFull:
      case CallUiOverlayState.connecting:
        content = const CallInCallContent();
        break;
      default:
        content = const SizedBox.shrink();
    }
    return Positioned.fill(child: content);
  }
}

/// 小窗内容：
/// - 呼叫中：头像/昵称 + 接听/挂断
/// - 通话中：远端视频 + 右下角时长
class _PipMini extends StatelessWidget {
  const _PipMini();
  @override
  Widget build(BuildContext context) {
    final CallService call = CallService.to;
    final state = call.state;
    final ses = call.current;
    if (state == CallState.ringingIncoming || state == CallState.ringingOutgoing) {
      final String nick = ses?.peerNickname ?? '';
      final String avatar = ses?.peerAvatar ?? '';
      final bool isIncoming = state == CallState.ringingIncoming;
      return Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18.r,
              backgroundColor: Colors.white24,
              backgroundImage: avatar.isNotEmpty
                  ? ExtendedNetworkImageProvider(avatar, cache: true)
                  : null,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                nick,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white, fontSize: 13.sp),
              ),
            ),
            SizedBox(width: 8.w),
            if (isIncoming) ...[
              _miniAction(
                icon: Icons.call,
                color: Colors.greenAccent.shade400,
                onTap: () async {
                  if (Get.isRegistered<CallRingingLogic>()) {
                    await Get.find<CallRingingLogic>().onAccept();
                  } else {
                    await CallService.to.answerIncoming(accepted: true);
                  }
                },
              ),
              SizedBox(width: 8.w),
            ],
            _miniAction(
              icon: Icons.call_end,
              color: AppColor.dangerColorDanger.color,
              onTap: () async {
                if (Get.isRegistered<CallRingingLogic>()) {
                  await Get.find<CallRingingLogic>().onRejectOrHangup();
                } else {
                  final s = CallService.to.state;
                  if (s == CallState.ringingIncoming) {
                    await CallService.to.answerIncoming(accepted: false);
                  } else if (s == CallState.ringingOutgoing) {
                    await CallService.to.cancelOutgoing();
                  } else {
                    await CallService.to.hangup();
                  }
                }
              },
            ),
          ],
        ),
      );
    }
    // 通话中：远端画面 + 时长
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Stack(
        children: [
          const RemoteCanvasView(host: CanvasHost.pip),
          Positioned(
            bottom: 4.h,
            right: 6.w,
            child: Obx(() {
              final seconds = Get.isRegistered<CallInCallLogic>()
                  ? Get.find<CallInCallLogic>().callSeconds.value
                  : 0;
              final mm = (seconds ~/ 60).toString().padLeft(2, '0');
              final ss = (seconds % 60).toString().padLeft(2, '0');
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text('$mm:$ss', style: TextStyle(color: Colors.white, fontSize: 10.sp)),
              );
            }),
          )
        ],
      ),
    );
  }
}

Widget _miniAction({required IconData icon, required Color color, required VoidCallback onTap}) {
  return SizedBox(
    width: 32.w,
    height: 32.w,
    child: Material(
      color: color,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Icon(icon, color: Colors.white, size: 18.sp),
      ),
    ),
  );
}

class _PipRemotePlayer extends StatefulWidget {
  const _PipRemotePlayer();
  @override
  State<_PipRemotePlayer> createState() => _PipRemotePlayerState();
}

class _PipRemotePlayerState extends State<_PipRemotePlayer> {
  Widget? _player;
  int? _viewId;
  StreamSubscription<CallState>? _sub;

  @override
  void initState() {
    super.initState();
    _attach();
    _sub = CallService.to.watchState().listen((s) {
      if (s == CallState.connecting || s == CallState.inCall) {
        _detach().then((_) => _attach());
      } else if (s == CallState.ended || s == CallState.idle) {
        _detach();
      }
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    _detach();
    super.dispose();
  }

  Future<void> _attach() async {
    try {
      final logic = Get.isRegistered<CallInCallLogic>() ? Get.find<CallInCallLogic>() : null;
      final streamID = logic?.service.current?.remoteStreamId;
      if (streamID == null || streamID.isEmpty) return;
      _player = await ZegoExpressEngine.instance.createCanvasView((int viewID) async {
        _viewId = viewID;
        final canvas = ZegoCanvas.view(_viewId!);
        await ZegoExpressEngine.instance.startPlayingStream(streamID, canvas: canvas);
        if (mounted) setState(() {});
      });
      if (mounted) setState(() {});
    } catch (_) {}
  }

  Future<void> _detach() async {
    try {
      if (_viewId != null) {
        final logic = Get.isRegistered<CallInCallLogic>() ? Get.find<CallInCallLogic>() : null;
        final streamID = logic?.service.current?.remoteStreamId;
        if (streamID != null && streamID.isNotEmpty) {
          await ZegoExpressEngine.instance.stopPlayingStream(streamID);
        }
        await ZegoExpressEngine.instance.destroyCanvasView(_viewId!);
        _viewId = null;
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return _player ?? Container(color: Colors.black);
  }
}
