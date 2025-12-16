import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../core/logger/app_logger.dart';
import '../../../features/call/service/call_service.dart';
import '../../../widgets/app_image.dart';

/// 机器人视频播放器：用于机器人通话时播放 HLS 视频流
class RobotVideoPlayer extends StatefulWidget {
  const RobotVideoPlayer({super.key, this.streamUrl});

  /// HLS 流地址（若为 null 则从当前会话读取）
  final String? streamUrl;

  @override
  State<RobotVideoPlayer> createState() => _RobotVideoPlayerState();
}

class _RobotVideoPlayerState extends State<RobotVideoPlayer> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _hasError = false;
  String? _currentUrl;
  bool _hasTriggeredEnd = false; // 防止重复触发结束事件

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  @override
  void didUpdateWidget(covariant RobotVideoPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    final newUrl = _resolveUrl();
    if (newUrl != _currentUrl && newUrl != null && newUrl.isNotEmpty) {
      _initPlayer();
    }
  }

  String? _resolveUrl() {
    if (widget.streamUrl != null && widget.streamUrl!.isNotEmpty) {
      return widget.streamUrl;
    }
    return CallService.to.current?.robotStreamUrl;
  }

  Future<void> _initPlayer() async {
    final url = _resolveUrl();
    if (url == null || url.isEmpty) {
      appLogger.logger.w('[RobotVideoPlayer] no stream url available');
      return;
    }

    // 避免重复初始化相同 URL
    if (_currentUrl == url && _isInitialized) return;

    // 释放旧播放器
    await _disposeController();

    _currentUrl = url;
    _hasError = false;
    _hasTriggeredEnd = false;

    try {
      appLogger.logger.i('[RobotVideoPlayer] initializing: $url');

      _controller = VideoPlayerController.networkUrl(
        Uri.parse(url),
        videoPlayerOptions: VideoPlayerOptions(
          mixWithOthers: false,
          allowBackgroundPlayback: false,
        ),
      );

      await _controller!.initialize();

      if (!mounted) return;

      // 监听播放状态变化（检测视频播放结束）
      _controller!.addListener(_onVideoStateChanged);

      // 不循环播放，视频结束后自动挂断（与 H5 行为一致）
      await _controller!.setLooping(false);
      // 开始播放
      await _controller!.play();

      setState(() {
        _isInitialized = true;
        _hasError = false;
      });

      appLogger.logger.i('[RobotVideoPlayer] playback started');
    } catch (e, st) {
      appLogger.logger.e(
        '[RobotVideoPlayer] init failed: $e',
        error: e,
        stackTrace: st,
      );
      if (mounted) {
        setState(() {
          _hasError = true;
          _isInitialized = false;
        });
      }
    }
  }

  Future<void> _disposeController() async {
    try {
      _controller?.removeListener(_onVideoStateChanged);
      await _controller?.pause();
      await _controller?.dispose();
    } catch (_) {}
    _controller = null;
    _isInitialized = false;
  }

  /// 监听视频播放状态变化，检测播放结束
  void _onVideoStateChanged() {
    if (_controller == null || !mounted || _hasTriggeredEnd) return;

    final value = _controller!.value;
    // 检测视频是否播放结束：position >= duration 且非循环模式
    if (value.isInitialized &&
        value.position >= value.duration &&
        value.duration > Duration.zero &&
        !value.isLooping) {
      _hasTriggeredEnd = true;
      appLogger.logger.i(
        '[RobotVideoPlayer] video ended, triggering auto hangup',
      );
      // 视频播放结束，自动挂断机器人通话
      _triggerAutoHangup();
    }
  }

  /// 触发自动挂断（延迟执行避免在 listener 中直接修改状态）
  void _triggerAutoHangup() {
    // 使用 addPostFrameCallback 确保在当前帧结束后执行
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      try {
        final service = CallService.to;
        if (service.isRobotCall) {
          appLogger.logger.i('[RobotVideoPlayer] auto hangup robot call');
          service.hangupRobotCall();
        }
      } catch (e) {
        appLogger.logger.e('[RobotVideoPlayer] auto hangup failed: $e');
      }
    });
  }

  @override
  void dispose() {
    _disposeController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 显示占位图：未初始化或有错误
    if (!_isInitialized || _hasError || _controller == null) {
      return _buildPlaceholder();
    }

    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: _controller!.value.size.width,
          height: _controller!.value.size.height,
          child: VideoPlayer(_controller!),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    final service = CallService.to;
    final avatar = (() {
      final p = service.peerUser?.portrait;
      if (p != null && p.trim().isNotEmpty) return p;
      return service.current?.peerAvatar ?? '';
    })();

    if (avatar.isNotEmpty) {
      return Stack(
        fit: StackFit.expand,
        children: [
          AppImage.network(
            url: avatar,
            fit: BoxFit.cover,
          ),
          // 半透明遮罩
          Container(color: const Color(0x33000000)),
          // 加载指示器
          if (!_hasError)
            const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                strokeWidth: 2,
              ),
            ),
        ],
      );
    }

    return Container(
      color: Colors.black,
      child: !_hasError
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                strokeWidth: 2,
              ),
            )
          : null,
    );
  }
}

/// 机器人视频播放器控制器（GetX 服务，用于管理播放状态）
class RobotVideoController extends GetxController {
  VideoPlayerController? _playerController;

  final RxBool isPlaying = false.obs;
  final RxBool isInitialized = false.obs;
  final RxBool hasError = false.obs;

  String? _currentUrl;

  /// 初始化并开始播放
  Future<void> initialize(String url) async {
    if (_currentUrl == url && isInitialized.value) return;

    await release();
    _currentUrl = url;

    try {
      _playerController = VideoPlayerController.networkUrl(
        Uri.parse(url),
        videoPlayerOptions: VideoPlayerOptions(
          mixWithOthers: false,
          allowBackgroundPlayback: false,
        ),
      );

      await _playerController!.initialize();
      await _playerController!.setLooping(true);
      await _playerController!.play();

      isInitialized.value = true;
      isPlaying.value = true;
      hasError.value = false;

      // 监听播放状态
      _playerController!.addListener(_onPlayerUpdate);
    } catch (e) {
      appLogger.logger.e('[RobotVideoController] init failed: $e');
      hasError.value = true;
      isInitialized.value = false;
    }
  }

  void _onPlayerUpdate() {
    if (_playerController == null) return;
    isPlaying.value = _playerController!.value.isPlaying;
  }

  /// 暂停播放
  Future<void> pause() async {
    await _playerController?.pause();
  }

  /// 恢复播放
  Future<void> play() async {
    await _playerController?.play();
  }

  /// 获取原生播放器控制器（供 VideoPlayer widget 使用）
  VideoPlayerController? get playerController => _playerController;

  /// 释放资源
  Future<void> release() async {
    _playerController?.removeListener(_onPlayerUpdate);
    await _playerController?.pause();
    await _playerController?.dispose();
    _playerController = null;
    _currentUrl = null;
    isInitialized.value = false;
    isPlaying.value = false;
    hasError.value = false;
  }

  @override
  void onClose() {
    release();
    super.onClose();
  }
}
