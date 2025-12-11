import 'dart:async';
import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_sound/flutter_sound.dart';

/// 语音录制结束后返回的数据体，包含文件路径与时长。
class VoiceRecordingResult {
  const VoiceRecordingResult({required this.path, required this.duration});

  final String path;
  final Duration duration;
}

/// 语音录制生命周期的回调集合。
///
/// UI/逻辑可按需监听开始、进度、取消、完成与错误事件。
class VoiceRecorderCallbacks {
  const VoiceRecorderCallbacks({
    this.onStart,
    this.onProgress,
    this.onCancel,
    this.onComplete,
    this.onError,
  });

  final VoidCallback? onStart;
  final ValueChanged<Duration>? onProgress;
  final VoidCallback? onCancel;
  final ValueChanged<VoiceRecordingResult>? onComplete;
  final ValueChanged<Object>? onError;
}

/// 语音录制控制的最小接口，便于注入测试实现。
abstract class ChatVoiceRecorder {
  Future<bool> ensureReady();
  Future<void> start({
    required String filePath,
    VoiceRecorderCallbacks? callbacks,
  });
  Future<VoiceRecordingResult?> stop({bool discard = false});
  Future<void> dispose();

  /// 设置最大时长到达时的回调
  set onMaxDurationReached(VoidCallback? callback);
}

/// 对 `FlutterSoundRecorder` 进行二次封装，提供易于测试的控制器。
class VoiceRecorderController implements ChatVoiceRecorder {
  VoiceRecorderController(this._recorder);

  final FlutterSoundRecorder _recorder;

  /// 最大录制时长（秒）
  static const int maxRecordingSeconds = 60;

  bool _ready = false;
  Timer? _timer;
  DateTime? _startAt;
  String? _currentPath;
  VoiceRecorderCallbacks? _callbacks;

  /// 最大时长到达时的回调，用于外部触发停止录制
  VoidCallback? _onMaxDurationReached;

  @override
  set onMaxDurationReached(VoidCallback? callback) {
    _onMaxDurationReached = callback;
  }

  /// 确保录音设备已初始化并可用。
  @override
  Future<bool> ensureReady() async {
    if (_ready) return true;
    try {
      final AudioSession session = await AudioSession.instance;
      await session.configure(
        AudioSessionConfiguration(
          avAudioSessionCategory: AVAudioSessionCategory.playAndRecord,
          avAudioSessionCategoryOptions:
              AVAudioSessionCategoryOptions.allowBluetooth |
              AVAudioSessionCategoryOptions.defaultToSpeaker,
          avAudioSessionMode: AVAudioSessionMode.spokenAudio,
          androidAudioAttributes: AndroidAudioAttributes(
            contentType: AndroidAudioContentType.speech,
            usage: AndroidAudioUsage.voiceCommunication,
          ),
          androidAudioFocusGainType: AndroidAudioFocusGainType.gain,
        ),
      );
      await _recorder.openRecorder();
      _ready = true;
    } on Exception {
      _ready = false;
    }
    return _ready;
  }

  /// 开始录制，将录音写入 [filePath]，并触发对应回调。
  @override
  Future<void> start({
    required String filePath,
    VoiceRecorderCallbacks? callbacks,
  }) async {
    if (!await ensureReady()) return;
    _callbacks = callbacks;
    try {
      await _recorder.startRecorder(codec: Codec.aacADTS, toFile: filePath);
      _currentPath = filePath;
      _startAt = DateTime.now();
      _callbacks?.onStart?.call();
      _timer?.cancel();
      if (_callbacks?.onProgress != null) {
        _timer = Timer.periodic(const Duration(milliseconds: 200), (_) {
          final DateTime? started = _startAt;
          if (started == null) return;
          final Duration elapsed = DateTime.now().difference(started);
          _callbacks?.onProgress?.call(elapsed);

          // 检查是否达到最大录制时长
          if (elapsed.inSeconds >= maxRecordingSeconds) {
            _onMaxDurationReached?.call();
          }
        });
      }
    } catch (error) {
      _callbacks?.onError?.call(error);
      _callbacks = null;
      rethrow;
    }
  }

  /// 停止录制，返回录音结果；当 [discard] 为 true 时丢弃文件。
  @override
  Future<VoiceRecordingResult?> stop({bool discard = false}) async {
    if (!_ready) return null;
    if (_recorder.isStopped) return null;
    try {
      await _recorder.stopRecorder();
    } catch (error) {
      _callbacks?.onError?.call(error);
      _callbacks = null;
      return null;
    } finally {
      _timer?.cancel();
      _timer = null;
    }

    final String? path = _currentPath;
    final DateTime? startAt = _startAt;
    _currentPath = null;
    _startAt = null;

    if (discard || path == null || startAt == null) {
      _callbacks?.onCancel?.call();
      _callbacks = null;
      if (path != null && File(path).existsSync()) {
        try {
          File(path).deleteSync();
        } catch (_) {}
      }
      return null;
    }

    final Duration duration = DateTime.now().difference(startAt);
    final VoiceRecordingResult result = VoiceRecordingResult(
      path: path,
      duration: duration,
    );
    _callbacks?.onComplete?.call(result);
    _callbacks = null;
    return result;
  }

  /// 释放资源，需在控制器销毁时调用。
  @override
  Future<void> dispose() async {
    _timer?.cancel();
    _timer = null;
    if (!_ready) return;
    try {
      if (!_recorder.isStopped) {
        await _recorder.stopRecorder();
      }
      await _recorder.closeRecorder();
    } catch (_) {}
  }
}
