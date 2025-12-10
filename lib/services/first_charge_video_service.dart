import 'dart:async';
import 'dart:collection';
import 'dart:math';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../core/logger/app_logger.dart';
import 'app_config_service.dart';

/// 首充视频缓存服务：负责首充弹窗的视频预加载、复用与释放。
/// 通过维护一个可复用的控制器池，降低弹窗首次打开时的加载延迟。
/// 集成磁盘缓存，避免重复下载，提升加载速度。
class FirstChargeVideoService extends GetxService {
  FirstChargeVideoService();

  static FirstChargeVideoService get to => Get.find<FirstChargeVideoService>();

  // 磁盘缓存管理器：用于缓存视频文件到本地
  static final CacheManager _diskCacheManager = CacheManager(
    Config(
      'first_charge_videos',
      stalePeriod: const Duration(days: 7), // 7天过期
      maxNrOfCacheObjects: 20, // 最多缓存20个视频文件
      repo: JsonCacheInfoRepository(databaseName: 'first_charge_video_cache'),
      fileService: HttpFileService(),
    ),
  );

  // 内存池配置：根据首充场景优化
  // 最多缓存多少个空闲控制器（全局）- 提高到5个以支持多视频
  static const int _maxTotalIdle = 5;
  // 同一 URL 最多缓存多少个空闲控制器
  static const int _maxIdlePerUrl = 1;
  // 控制器空闲多久后自动释放，避免长期占用内存
  static const Duration _idleKeepAlive = Duration(seconds: 60);

  final Map<String, List<_VideoEntry>> _idlePool =
      <String, List<_VideoEntry>>{};
  final Set<_VideoEntry> _inUse = <_VideoEntry>{};
  final Set<String> _warming = <String>{};
  final Random _random = Random();
  Worker? _videoConfigWorker;

  @override
  void onInit() {
    super.onInit();
    if (Get.isRegistered<AppConfigService>()) {
      final AppConfigService config = AppConfigService.to;
      // 配置更新时启动预热
      _videoConfigWorker = ever<List<String>>(
        config.firstChargeVideos,
        (urls) => warmUp(urls),
      );
      // 启动阶段若已存在配置，立即预热
      unawaited(warmUp(config.firstChargeVideos));
    }
  }

  @override
  void onClose() {
    _videoConfigWorker?.dispose();
    for (final _VideoEntry entry in _inUse.toList()) {
      _disposeEntry(entry);
    }
    for (final _VideoEntry entry
        in _idlePool.values.expand((list) => list).toList()) {
      _disposeEntry(entry);
    }
    _idlePool.clear();
    _inUse.clear();
    _warming.clear();
    super.onClose();
  }

  /// 预热指定 URL 列表。
  /// [preloadCount] 控制并发预热的数量，避免影响启动速度。
  /// 默认预热所有视频以确保首充弹窗快速加载。
  Future<void> warmUp(List<String> urls, {int? preloadCount}) async {
    if (urls.isEmpty) return;
    final Iterable<String> unique = LinkedHashSet<String>.from(urls);
    // 如果未指定预热数量，则预热所有视频
    final int targetCount = preloadCount ?? unique.length;
    int prepared = 0;
    for (final String url in unique) {
      if (prepared >= targetCount) break;
      final List<_VideoEntry> idle = _idlePool.putIfAbsent(
        url,
        () => <_VideoEntry>[],
      );
      if (idle.isNotEmpty || _warming.contains(url)) {
        prepared++;
        continue;
      }
      if (_inUse.any((entry) => entry.url == url)) {
        prepared++;
        continue;
      }
      _warming.add(url);
      // 异步创建 entry
      unawaited(
        _createEntry(url)
            .then((entry) {
              idle.add(entry);
              return entry.initFuture;
            })
            .then((_) {
              _warming.remove(url);
              _shrinkIfNeeded();
            })
            .catchError((Object error, StackTrace stack) {
              _warming.remove(url);
              appLogger.logger.w(
                '首充视频预热失败: $url',
                error: error,
                stackTrace: stack,
              );
            }),
      );
      prepared++;
    }
  }

  /// 获取一个可用的视频控制器句柄，若资源不可用则返回 null。
  /// [preferredUrl] 可显式指定首选 URL，实现定向预加载。
  Future<FirstChargeVideoHandle?> acquire(
    List<String> urls, {
    String? preferredUrl,
  }) async {
    if (urls.isEmpty) return null;
    final String? url = _pickUrl(urls, preferredUrl);
    if (url == null) return null;
    _VideoEntry? entry;
    try {
      entry = await _take(url);
    } catch (error, stack) {
      appLogger.logger.w(
        '首充视频获取失败，尝试降级到其他资源: $url',
        error: error,
        stackTrace: stack,
      );
      _evict(url);
      final List<String> fallback = urls
          .where((element) => element != url)
          .toList();
      if (fallback.isEmpty) return null;
      return acquire(fallback);
    }
    return FirstChargeVideoHandle._(entry: entry, service: this);
  }

  /// 对外暴露：当前是否存在可用的预热资源，便于外部判断是否需要兜底逻辑。
  bool hasWarmResource(List<String> urls) {
    return urls.any((url) {
      final List<_VideoEntry>? idle = _idlePool[url];
      return idle != null && idle.isNotEmpty;
    });
  }

  Future<_VideoEntry> _take(String url) async {
    final List<_VideoEntry> idle = _idlePool.putIfAbsent(
      url,
      () => <_VideoEntry>[],
    );
    _VideoEntry entry;
    if (idle.isNotEmpty) {
      entry = idle.removeLast();
      entry.disposeTimer?.cancel();
      entry.disposeTimer = null;
    } else {
      entry = await _createEntry(url);
    }
    _inUse.add(entry);
    try {
      await entry.initFuture;
    } catch (error) {
      _inUse.remove(entry);
      _disposeEntry(entry);
      rethrow;
    }
    entry.lastUsed = DateTime.now();
    return entry;
  }

  String? _pickUrl(List<String> urls, String? preferredUrl) {
    final List<String> available = urls.where((url) => url.isNotEmpty).toList();
    if (available.isEmpty) return null;
    if (preferredUrl != null && available.contains(preferredUrl)) {
      return preferredUrl;
    }
    // 优先选择已有缓存的 URL，命中率更高
    final List<String> cached = available
        .where((url) => (_idlePool[url]?.isNotEmpty ?? false))
        .toList(growable: false);
    if (cached.isNotEmpty) {
      return cached[_random.nextInt(cached.length)];
    }
    return available[_random.nextInt(available.length)];
  }

  Future<_VideoEntry> _createEntry(String url) async {
    // 直接使用工厂方法创建带缓存的 entry
    return await _VideoEntry.createWithCache(url, _diskCacheManager);
  }

  void _release(_VideoEntry entry) {
    if (!_inUse.remove(entry)) return;
    if (entry.disposed) return;
    entry.lastUsed = DateTime.now();
    entry.controller.pause();
    unawaited(entry.controller.seekTo(Duration.zero));

    final List<_VideoEntry> idle = _idlePool.putIfAbsent(
      entry.url,
      () => <_VideoEntry>[],
    );
    entry.disposeTimer?.cancel();
    entry.disposeTimer = null;

    if (idle.length >= _maxIdlePerUrl) {
      final _VideoEntry evicted = idle.removeAt(0);
      evicted.disposeTimer?.cancel();
      evicted.disposeTimer = null;
      _scheduleDispose(evicted);
    }

    idle.add(entry);
    entry.disposeTimer = Timer(_idleKeepAlive, () {
      idle.remove(entry);
      entry.disposeTimer = null;
      _scheduleDispose(entry);
    });
    _shrinkIfNeeded();
  }

  void _evict(String url) {
    final List<_VideoEntry>? idle = _idlePool[url];
    if (idle != null) {
      for (final _VideoEntry entry in idle) {
        entry.disposeTimer?.cancel();
        entry.disposeTimer = null;
        _scheduleDispose(entry);
      }
      idle.clear();
    }
    final Iterable<_VideoEntry> usingEntries = _inUse
        .where((entry) => entry.url == url)
        .toList();
    for (final _VideoEntry entry in usingEntries) {
      _scheduleDispose(entry);
      _inUse.remove(entry);
    }
    _idlePool.remove(url);
  }

  void _shrinkIfNeeded() {
    final List<_VideoEntry> allIdle = _idlePool.values
        .expand((list) => list)
        .toList();
    if (allIdle.length <= _maxTotalIdle) return;
    allIdle.sort((a, b) => a.lastUsed.compareTo(b.lastUsed));
    while (allIdle.length > _maxTotalIdle) {
      final _VideoEntry entry = allIdle.removeAt(0);
      final List<_VideoEntry>? list = _idlePool[entry.url];
      list?.remove(entry);
      entry.disposeTimer?.cancel();
      entry.disposeTimer = null;
      _scheduleDispose(entry);
    }
  }

  void _scheduleDispose(_VideoEntry entry) {
    if (entry.disposed) return;
    Future.microtask(() => _disposeEntry(entry));
  }

  void _disposeEntry(_VideoEntry entry) {
    if (entry.disposed) return;
    entry.disposed = true;
    entry.disposeTimer?.cancel();
    entry.disposeTimer = null;
    entry.controller.dispose();
  }
}

/// 视频控制器句柄：包装控制器与释放逻辑，避免调用方直接操作底层缓存。
class FirstChargeVideoHandle {
  FirstChargeVideoHandle._({
    required _VideoEntry entry,
    required FirstChargeVideoService service,
  }) : _entry = entry,
       _service = service;

  final _VideoEntry _entry;
  final FirstChargeVideoService _service;

  VideoPlayerController get controller => _entry.controller;
  Future<void> get ready => _entry.initFuture;
  String get url => _entry.url;

  /// 归还控制器到缓存池。调用后不要再持有 controller 实例。
  void release() {
    _service._release(_entry);
  }
}

class _VideoEntry {
  _VideoEntry({
    required this.url,
    required this.controller,
    required this.initFuture,
  }) : lastUsed = DateTime.now();

  /// 工厂方法：支持缓存加载的视频 Entry
  static Future<_VideoEntry> createWithCache(
    String url,
    CacheManager cacheManager,
  ) async {
    VideoPlayerController controller;

    try {
      // 尝试从磁盘缓存获取文件
      final file = await cacheManager.getSingleFile(url);
      appLogger.logger.d('首充视频使用缓存: $url');
      controller = VideoPlayerController.file(file)
        ..setLooping(true)
        ..setVolume(0);
    } catch (error, stack) {
      appLogger.logger.w(
        '首充视频缓存失败，降级为网络播放: $url',
        error: error,
        stackTrace: stack,
      );
      // 缓存失败，降级为网络播放
      controller = VideoPlayerController.networkUrl(Uri.parse(url))
        ..setLooping(true)
        ..setVolume(0);
    }

    return _VideoEntry(
      url: url,
      controller: controller,
      initFuture: controller.initialize(),
    );
  }

  final String url;
  final VideoPlayerController controller;
  final Future<void> initFuture;
  DateTime lastUsed;
  bool disposed = false;
  Timer? disposeTimer;
}
