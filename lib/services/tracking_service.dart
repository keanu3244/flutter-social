import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../constants/app.dart';
import '../core/logger/app_logger.dart';
import '../core/utils/device_info/device_info_utils.dart';
import 'user_service.dart';

/// 埋点事件类型
enum TrackingEventType {
  /// 网页类
  h5log('h5log'),

  /// 心跳类
  basic('basic'),

  /// 性能监控
  h5quality('h5quality')
  ;

  const TrackingEventType(this.value);

  final String value;
}

/// 埋点服务配置
class TrackingConfig {
  /// 是否启用埋点上报
  final bool enable;

  /// 上报域名
  final String domain;

  /// 上报路径
  final String path;

  /// 事件类型
  final TrackingEventType eventType;

  /// 批量上报队列大小
  final int batchSize;

  const TrackingConfig({
    this.enable = true,
    required this.domain,
    this.path = '/log/upload',
    this.eventType = TrackingEventType.h5log,
    this.batchSize = 10,
  });
}

/// 埋点基础参数
class _TrackingBaseParams {
  /// License
  static const String lc = '6000000000000001';

  /// 渠道号
  static String get cc => AppConstants.cc;

  /// 客户端版本标识
  static String get cv => AppConstants.cv;

  /// 设备 ID
  static String get devi => DeviceInfoUtils.allDeviceInfo?.udid ?? '';

  /// 操作系统版本（与 JS SDK getOS() 保持一致）
  static String get osversion {
    if (Platform.isIOS) {
      return 'ios';
    } else if (Platform.isAndroid) {
      return 'android';
    }
    return 'other';
  }

  /// 来源（Flutter 客户端标识为 App 内环境）
  /// JS SDK: weixin/mqq/weibo/inke/other
  /// Flutter 客户端: iphone/android
  static String get source => Platform.isIOS ? 'iphone' : 'android';

  /// 用户 ID
  static int get mdUserid => UserService.to.uid ?? 0;
}

/// 埋点服务
/// 实现与 @inkefe/ik-tracking 相同的功能
class TrackingService extends GetxService {
  /// 默认埋点实例 tag
  static const String defaultTag = 'tracking_default';

  /// 心跳埋点实例 tag
  static const String basicTag = 'tracking_basic';

  /// 获取默认埋点实例
  static TrackingService get to => Get.find<TrackingService>(tag: defaultTag);

  /// 获取心跳埋点实例
  static TrackingService get basic => Get.find<TrackingService>(tag: basicTag);

  final TrackingConfig config;

  /// 专用 Dio 实例（不走业务拦截器）
  late final Dio _dio;

  /// 批量上报队列
  final List<Map<String, dynamic>> _batchQueue = [];

  /// 公共扩展参数
  Map<String, dynamic> _commonEinfo = {};

  /// 可覆盖的基础参数
  Map<String, dynamic> _overrideParams = {};

  TrackingService({required this.config});

  @override
  void onInit() {
    super.onInit();
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
      ),
    );
    appLogger.logger.d('TrackingService 初始化完成: ${config.eventType.value}');
  }

  @override
  void onClose() {
    // 关闭时强制上报剩余队列
    forceBatchReport();
    _dio.close();
    super.onClose();
  }

  /// 设置/修改埋点基础参数（与 JS SDK setMdParams 一致）
  /// md_einfo 会进行深度合并，其他参数浅合并
  void setMdParams(Map<String, dynamic> mdParams) {
    // 处理 md_einfo 深度合并
    if (mdParams.containsKey('md_einfo') && mdParams['md_einfo'] is Map) {
      _commonEinfo = {
        ..._commonEinfo,
        ...(mdParams['md_einfo'] as Map<String, dynamic>),
      };
      mdParams = Map<String, dynamic>.from(mdParams)..remove('md_einfo');
    }
    // 其他参数浅合并
    _overrideParams = {..._overrideParams, ...mdParams};
    appLogger.logger.d('埋点配置修改成功: $_overrideParams, einfo=$_commonEinfo');
  }

  /// 设置公共扩展参数
  void setCommonEinfo(Map<String, dynamic> einfo) {
    _commonEinfo = {..._commonEinfo, ...einfo};
  }

  /// 设置用户 ID（兼容 JS SDK 的 setMdUserId 方法）
  /// 由于 Flutter 中通过 UserService 自动获取，此方法为空实现
  void setMdUserId(int uid) {
    // Flutter 中通过 UserService.to.uid 自动获取
    appLogger.logger.d('TrackingService.setMdUserId: $uid (由 UserService 自动管理)');
  }

  /// 单次上报
  Future<bool> report(String eid, [Map<String, dynamic>? einfo]) async {
    if (!config.enable) {
      appLogger.logger.d('埋点上报已禁用: $eid');
      return false;
    }

    final data = _buildReportData(eid, einfo);
    return _upload(data);
  }

  /// 批量上报 - 加入队列
  void batchReport(String eid, [Map<String, dynamic>? einfo]) {
    if (!config.enable) {
      appLogger.logger.d('埋点上报已禁用: $eid');
      return;
    }

    final data = _buildReportData(eid, einfo);
    _batchQueue.add(data);

    if (_batchQueue.length >= config.batchSize) {
      _flushBatch();
    }
  }

  /// 强制上报批量队列
  Future<void> forceBatchReport() async {
    await _flushBatch();
  }

  /// 构建上报数据（与 JS SDK mergeMdParams 一致）
  Map<String, dynamic> _buildReportData(String eid, Map<String, dynamic>? einfo) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;

    // 获取可能被覆盖的参数
    final userId = _overrideParams['md_userid'] as int? ?? _TrackingBaseParams.mdUserid;
    final sourceStr = _overrideParams['source'] as String? ?? _TrackingBaseParams.source;

    // 计算校验值
    final chk = _generateChk(sourceStr, userId, timestamp);

    // 合并扩展参数
    final mergedEinfo = <String, dynamic>{
      ..._commonEinfo,
      ...?einfo,
    };

    // 构建基础数据
    final data = <String, dynamic>{
      // 原子参数
      'lc': _overrideParams['lc'] ?? _TrackingBaseParams.lc,
      'cc': _overrideParams['cc'] ?? _TrackingBaseParams.cc,
      'ua': _overrideParams['ua'] ?? _buildUserAgent(),
      'devi': _overrideParams['devi'] ?? _TrackingBaseParams.devi,
      'osversion': _overrideParams['osversion'] ?? _TrackingBaseParams.osversion,
      'source': sourceStr,
      // 用户信息
      'md_userid': userId,
      'md_url': _overrideParams['md_url'] ?? _buildMdUrl(),
      'md_chk': chk,
      // 事件属性
      'md_eid': eid,
      'md_etime': '$timestamp',
      'md_einfo': mergedEinfo,
      // 协议参数
      'cv': _overrideParams['cv'] ?? _TrackingBaseParams.cv,
      'md_etype': config.eventType.value,
    };

    return data;
  }

  /// 生成校验值（与 JS SDK getMdChk() 完全一致）
  /// JS SDK 算法: confusion + source + md_userid + md_etime + confusion
  /// 然后使用自定义 encodeBase64 编码
  String _generateChk(String source, int userId, int timestamp) {
    const confusion = 'aWstdHJja2luZw=='; // Base64: "ik-trcking"
    final chk = '$confusion$source$userId$timestamp$confusion';
    // 使用与 JS SDK encodeBase64 相同的算法
    return _encodeBase64(chk);
  }

  /// 自定义 Base64 编码（与 JS SDK encodeBase64 完全一致）
  /// 逐字符处理，按 charCode 编码
  String _encodeBase64(String str) {
    const base64EncodeChars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';
    final StringBuffer out = StringBuffer();
    int i = 0;
    final int len = str.length;
    int c1, c2, c3;

    while (i < len) {
      c1 = str.codeUnitAt(i++) & 0xff;
      if (i == len) {
        out.write(base64EncodeChars[c1 >> 2]);
        out.write(base64EncodeChars[(c1 & 0x3) << 4]);
        out.write('==');
        break;
      }
      c2 = str.codeUnitAt(i++);
      if (i == len) {
        out.write(base64EncodeChars[c1 >> 2]);
        out.write(base64EncodeChars[((c1 & 0x3) << 4) | ((c2 & 0xf0) >> 4)]);
        out.write(base64EncodeChars[(c2 & 0xf) << 2]);
        out.write('=');
        break;
      }
      c3 = str.codeUnitAt(i++);
      out.write(base64EncodeChars[c1 >> 2]);
      out.write(base64EncodeChars[((c1 & 0x3) << 4) | ((c2 & 0xf0) >> 4)]);
      out.write(base64EncodeChars[((c2 & 0xf) << 2) | ((c3 & 0xc0) >> 6)]);
      out.write(base64EncodeChars[c3 & 0x3f]);
    }
    return out.toString();
  }

  /// 构建 User-Agent
  String _buildUserAgent() {
    final deviceInfo = DeviceInfoUtils.allDeviceInfo;
    if (deviceInfo == null) return '';

    if (Platform.isIOS && deviceInfo.iosInfo != null) {
      return '${deviceInfo.iosInfo!.model}/${deviceInfo.iosInfo!.systemVersion}';
    } else if (Platform.isAndroid && deviceInfo.androidInfo != null) {
      return '${deviceInfo.androidInfo!.brand} ${deviceInfo.androidInfo!.model}/${deviceInfo.androidInfo!.systemVersion}';
    }
    return '';
  }

  /// 构建 md_url（Flutter 客户端使用包名 + 版本）
  String _buildMdUrl() {
    final deviceInfo = DeviceInfoUtils.allDeviceInfo;
    if (deviceInfo == null) return '';
    return '${deviceInfo.appInfo.packageName}/${deviceInfo.appInfo.version}';
  }

  /// 上传埋点数据
  Future<bool> _upload(Map<String, dynamic> data) async {
    try {
      final jsonStr = jsonEncode(data);
      final compressed = _gzipCompress(jsonStr);

      // cv 从数据中获取（与 JS SDK uploadMdLog 一致）
      final cv = data['cv'] ?? _TrackingBaseParams.cv;
      final url = '${config.domain}${config.path}?cv=$cv';

      final response = await _dio.post<Map<String, dynamic>>(
        url,
        data: Stream.fromIterable([compressed]),
        options: Options(
          headers: {
            Headers.contentTypeHeader: 'application/octet-stream',
            Headers.contentLengthHeader: compressed.length,
          },
          responseType: ResponseType.json,
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        final result = response.data!;
        final count = result['count'] ?? result['data']?['count'] ?? 0;
        if (count > 0) {
          appLogger.logger.d('埋点上报成功: ${data['md_eid']}');
          return true;
        }
      }

      appLogger.logger.w('埋点上报失败: ${data['md_eid']}, status=${response.statusCode}');
      return false;
    } catch (e, s) {
      appLogger.logger.e('埋点上报异常: ${data['md_eid']}', error: e, stackTrace: s);
      return false;
    }
  }

  /// 批量上传
  Future<bool> _uploadBatch(List<Map<String, dynamic>> dataList) async {
    if (dataList.isEmpty) return true;

    try {
      // 批量上报时，将多个埋点 JSON 拼接成字符串
      final jsonStr = dataList.map((d) => jsonEncode(d)).join('');
      final compressed = _gzipCompress(jsonStr);

      final cv = dataList.first['cv'] ?? _TrackingBaseParams.cv;
      final url = '${config.domain}${config.path}?cv=$cv';

      final response = await _dio.post<Map<String, dynamic>>(
        url,
        data: Stream.fromIterable([compressed]),
        options: Options(
          headers: {
            Headers.contentTypeHeader: 'application/octet-stream',
            Headers.contentLengthHeader: compressed.length,
          },
          responseType: ResponseType.json,
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        final result = response.data!;
        final count = result['count'] ?? result['data']?['count'] ?? 0;
        if (count > 0) {
          appLogger.logger.d('批量埋点上报成功: ${dataList.length} 条');
          return true;
        }
      }

      appLogger.logger.w('批量埋点上报失败, status=${response.statusCode}');
      return false;
    } catch (e, s) {
      appLogger.logger.e('批量埋点上报异常', error: e, stackTrace: s);
      return false;
    }
  }

  /// 刷新批量队列
  Future<void> _flushBatch() async {
    if (_batchQueue.isEmpty) return;

    final toSend = List<Map<String, dynamic>>.from(_batchQueue);
    _batchQueue.clear();

    await _uploadBatch(toSend);
  }

  /// Gzip 压缩
  Uint8List _gzipCompress(String data) {
    final bytes = utf8.encode(data);
    final gzipEncoder = GZipEncoder();
    final compressed = gzipEncoder.encode(bytes);
    return Uint8List.fromList(compressed!);
  }
}

/// 获取上报域名
String _getTrackingDomain() {
  const isProduction = bool.fromEnvironment('dart.vm.product');
  if (isProduction) {
    // 生产环境域名
    return 'https://webtrack.${AppConstants.domain}';
  }
  // 测试环境域名
  return 'https://test-webtrack.inkezt.com';
}

/// 初始化埋点服务（在 InitialBinding 中调用）
void initTrackingServices() {
  final domain = _getTrackingDomain();

  // 默认埋点实例（h5log 类型）
  Get.put<TrackingService>(
    TrackingService(
      config: TrackingConfig(
        enable: true,
        domain: domain,
        eventType: TrackingEventType.h5log,
      ),
    ),
    tag: TrackingService.defaultTag,
    permanent: true,
  );

  // 心跳埋点实例（basic 类型）
  Get.put<TrackingService>(
    TrackingService(
      config: TrackingConfig(
        enable: true,
        domain: domain,
        eventType: TrackingEventType.basic,
      ),
    ),
    tag: TrackingService.basicTag,
    permanent: true,
  );

  appLogger.logger.d('埋点服务初始化完成, domain=$domain');
}
