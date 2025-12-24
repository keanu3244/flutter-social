import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:appsflyer_sdk/appsflyer_sdk.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../constants/app.dart';
import '../constants/storage_keys.dart';
import '../core/http/request/client.dart';
import '../core/logger/app_logger.dart';
import '../core/storage/storage_service.dart';
import '../core/utils/device_info/device_info_utils.dart';
import 'push_notification_service.dart';

class AppsFlyerService extends GetxService {
  static AppsFlyerService get to => Get.isRegistered<AppsFlyerService>() ? Get.find() : Get.put(AppsFlyerService());

  AppsflyerSdk? flyerSdk;

  // 固定配置的 AppsFlyer Dev Key
  static const String _appsFlyerDevKey = 'M3PFpAtasLFwju4Gwe3bCY';

  String get flyerKey => _appsFlyerDevKey;

  String get appId => AppConstants.afAppId;

  final StorageService _storage = StorageService();

  static const String _shareChannel = 'mobile_share';
  static const String _shareCampaign = 'summer_sale';
  static const Duration _networkProbeTimeout = Duration(seconds: 30);

  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  Timer? _connectivityTimeoutTimer;

  String afid = "";

  String? _inviteUid;

  String? get inviteUid => _inviteUid;

  String get _baseDeepLink => AppConstants.afRoute;

  Future<void>? _initFuture;
  bool _sdkStarted = false;

  Future<void> logPurchaseForAppsFlyer({
    required double paidAmount,
    required String paidCurrency,
  }) async {
    try {
      var eventValues = {
        "af_revenue": paidAmount,
        "af_price": paidAmount,
        "af_currency": paidCurrency,
      };
      await flyerSdk?.logEvent("af_purchase", eventValues);
    } catch (e) {
      appLogger.logger.e("_logPurchaseForAppsFlyer has error: ${e.toString()}");
    }
  }

  Future<void> init() async {
    if (_sdkStarted) {
      appLogger.logger.i('AppsFlyerService: 检测到重复初始化请求，忽略');
      return;
    }
    _sdkStarted = true;
    // 初始化前写一笔日志，方便定位 AF 生命周期是否被提前调用
    ClientRequest.sendLog({
      "title": "准备开始初始化AF",
      // 显示正常格式化的日期时间
      "time": DateTime.now().toIso8601String(),
    });
    // 尝试恢复上一次处理成功的邀请人 UID，避免丢失 deferred deep link 结果
    _inviteUid = _storage.read<String>(StorageKey.appsFlyerInviteUid);
    AppsFlyerOptions appsFlyerOptions = AppsFlyerOptions(
      afDevKey: flyerKey,
      appId: appId,
      appInviteOneLink: AppConstants.afTemplateId,
      showDebug: kDebugMode,
      disableAdvertisingIdentifier: false,
      manualStart: true,
      // "timeToWaitForATTUserAuthorization": 60,
      // "onInstallConversionDataListener": true,
    );
    flyerSdk = AppsflyerSdk(appsFlyerOptions);
    // Flutter 侧需要手动注册深链回调，对齐 Swift 的 deepLinkDelegate
    flyerSdk?.onDeepLinking(_handleDeepLinkResult);

    final customerUserId = await _resolveCustomerUserId();
    if (customerUserId.isNotEmpty) {
      flyerSdk?.setCustomerUserId(customerUserId);
    } else {
      appLogger.logger.w("初始化AF时未获取到customerUserId");
    }

    flyerSdk?.onInstallConversionData((res) async {
      appLogger.logger.d(
        "AF SDK触发onInstallConversionData回调 => $res",
      );
      ClientRequest.sendLog({
        "title": "AF SDK触发onInstallConversionData回调",
        "time": DateTime.now().toIso8601String(),
        "res": res,
      });
      if (res["status"] == "success" && res["payload"] != null) {
        Map<String, dynamic> payload = res["payload"];
        Map<String, dynamic> headers = {
          "utm-source": payload["media_source"] != null ? Uri.encodeComponent(payload["media_source"]) : "",
          "af_adgroup_id": payload["af_adgroup_id"] != null ? Uri.encodeComponent(payload["af_adgroup_id"]) : "",
          "af_adset": payload["af_adset"] != null ? Uri.encodeComponent(payload["af_adset"]) : "",
          "af_adset_id": payload["af_adset_id"] != null ? Uri.encodeComponent(payload["af_adset_id"]) : "",
          "af_status": payload["af_status"] != null ? Uri.encodeComponent(payload["af_status"]) : "",
          "af_agency": payload["af_agency"] != null ? Uri.encodeComponent(payload["af_agency"]) : "",
          "af_channel": payload["af_channel"] != null ? Uri.encodeComponent(payload["af_channel"]) : "",
          "campaign": payload["campaign"] != null ? Uri.encodeComponent(payload["campaign"]) : "",
          "campaign_id": payload["campaign_id"] != null ? Uri.encodeComponent(payload["campaign_id"]) : "",
        };
        _storage.write(StorageKey.appsFlyerData, headers);
        final osVersion = _resolveOsVersionForLog();

        // AF 回调 payload 里可能嵌入分享链接或 Base64 字段，需要主动解析
        final inviteUidFromPayload = _extractInviteUidFromPayload(payload);
        if (inviteUidFromPayload != null && inviteUidFromPayload.isNotEmpty) {
          unawaited(
            _persistInviteUid(
              inviteUidFromPayload,
              source: 'install_conversion',
            ),
          );
        }

        ClientRequest.sendLog({
          "title": "AF SDK触发onInstallConversionData回调后上传日志，条件是res['status'] == 'success' && res['payload'] != null",
          "time": DateTime.now().toIso8601String(),
          "res": headers,
        });

        // 确保 afid 可用
        if (afid.isEmpty) {
          afid = await flyerSdk?.getAppsFlyerUID() ?? "";
        }

        ClientRequest.uploadLog(
          afid: afid,
          cv: AppConstants.cv,
          osversion: osVersion,
          mdEid: 'nvwa_activate',
          mdEtype: 'basic',
        );
      }
    });
    flyerSdk?.onAppOpenAttribution((callback) {
      appLogger.logger.i('onAppOpenAttribution: $callback');
      ClientRequest.sendLog({
        "title": "AF SDK触发onAppOpenAttribution回调",
        "time": DateTime.now().toIso8601String(),
      });
    });

    // 重要：必须等待 initSdk 完成后再调用 startSDK
    // initSdk 会注册回调并初始化 SDK 配置
    try {
      final initResult = await flyerSdk?.initSdk(
        registerConversionDataCallback: true,
        registerOnAppOpenAttributionCallback: true,
        registerOnDeepLinkingCallback: true,
      );
      appLogger.logger.i("AppsFlyer initSdk 完成: $initResult");
      ClientRequest.sendLog({
        "title": "AppsFlyer initSdk 完成",
        "time": DateTime.now().toIso8601String(),
        "result": initResult?.toString(),
      });
    } catch (e, s) {
      appLogger.logger.e("AppsFlyer initSdk 异常", error: e, stackTrace: s);
      ClientRequest.sendLog({
        "title": "AppsFlyer initSdk 异常",
        "time": DateTime.now().toIso8601String(),
        "error": e.toString(),
      });
    }

    // initSdk 完成后再启动 SDK
    flyerSdk?.startSDK(
      onSuccess: () async {
        appLogger.logger.i("AppsFlyer SDK initialized successfully.");
        // SDK 启动成功后获取 AFID
        afid = await flyerSdk?.getAppsFlyerUID() ?? "";
        appLogger.logger.i("AppsFlyer UID: $afid");
        ClientRequest.sendLog({
          "title": "AppsFlyer SDK 初始化成功",
          "time": DateTime.now().toIso8601String(),
          "afid": afid,
        });
      },
      onError: (int errorCode, String errorMessage) {
        appLogger.logger.e(
          "Error initializing AppsFlyer SDK: Code $errorCode - $errorMessage",
        );
        ClientRequest.sendLog({
          "title": "AppsFlyer SDK 初始化失败",
          "time": DateTime.now().toIso8601String(),
          "error_code": errorCode,
          "error_message": errorMessage,
        });
      },
    );
  }

  Future<void> _initWhenNetworkReady() async {
    final networkReady = await _waitForNetworkConnectivity();
    if (networkReady) {
      ClientRequest.sendLog({
        "title": "AF 网络检测通过，准备启动 SDK",
        "time": DateTime.now().toIso8601String(),
      });
    } else {
      appLogger.logger.w('AppsFlyerService: 等待网络超时，继续尝试初始化');
      ClientRequest.sendLog({
        "title": "AF 等待网络超时，仍继续初始化",
        "time": DateTime.now().toIso8601String(),
      });
    }

    if (GetPlatform.isIOS && Get.isRegistered<PushNotificationService>()) {
      try {
        await PushNotificationService.to.init();
      } catch (e, s) {
        appLogger.logger.e(
          'AppsFlyerService: 触发推送初始化失败',
          error: e,
          stackTrace: s,
        );
        ClientRequest.sendLog({
          "title": "AppsFlyerService: 触发推送初始化失败",
          "time": DateTime.now().toIso8601String(),
          "error": e.toString(),
        });
      }
    }

    await init();
  }

  Future<bool> _waitForNetworkConnectivity() async {
    if (await _hasConnectivity()) {
      return true;
    }

    final completer = Completer<bool>();

    void settle(bool value) {
      if (!completer.isCompleted) {
        completer.complete(value);
      }
    }

    _clearConnectivityWaiters();

    _connectivitySubscription = _connectivity.onConnectivityChanged.listen((
      results,
    ) {
      if (_hasActiveInterface(results)) {
        settle(true);
      }
    });

    _connectivityTimeoutTimer = Timer(
      _networkProbeTimeout,
      () => settle(false),
    );

    final bool ready = await completer.future;
    _clearConnectivityWaiters();
    return ready;
  }

  Future<bool> _hasConnectivity() async {
    final dynamic checkResult = await _connectivity.checkConnectivity();
    if (checkResult is List<ConnectivityResult>) {
      return _hasActiveInterface(checkResult);
    }
    if (checkResult is ConnectivityResult) {
      return checkResult != ConnectivityResult.none;
    }
    return false;
  }

  void _clearConnectivityWaiters() {
    _connectivitySubscription?.cancel();
    _connectivitySubscription = null;
    _connectivityTimeoutTimer?.cancel();
    _connectivityTimeoutTimer = null;
  }

  bool _hasActiveInterface(List<ConnectivityResult> results) {
    return results.any((element) => element != ConnectivityResult.none);
  }

  Future<String> _resolveCustomerUserId() async {
    final cached = DeviceInfoUtils.allDeviceInfo?.udid;
    if (cached != null && cached.isNotEmpty) {
      return cached;
    }
    return await DeviceInfoUtils.getDeviceId();
  }

  /// 构造与原生一致的 `osversion` 字段，确保后台归因报表保持统一格式
  String _resolveOsVersionForLog() {
    final info = DeviceInfoUtils.allDeviceInfo;
    final iosVersion = info?.iosInfo?.systemVersion;
    if (iosVersion != null && iosVersion.isNotEmpty) {
      return 'ios_$iosVersion';
    }
    final androidVersion = info?.androidInfo?.systemVersion;
    if (androidVersion != null && androidVersion.isNotEmpty) {
      return 'android_$androidVersion';
    }
    final rawVersion = Platform.operatingSystemVersion;
    final platform = Platform.operatingSystem.toLowerCase();
    if (rawVersion.isNotEmpty) {
      return '${platform}_$rawVersion';
    }
    return platform;
  }

  Future<String?> generateInviteLink(String uid) async {
    if (uid.isEmpty) {
      throw ArgumentError('uid 不能为空');
    }
    if (_baseDeepLink.isEmpty) {
      appLogger.logger.e('未配置 AppsFlyer deep link 路径');
      return null;
    }
    if (flyerSdk == null) {
      throw StateError('AppsFlyer SDK 尚未初始化');
    }

    final encodedDeepLink = _buildEncodedDeepLink(uid);
    if (encodedDeepLink == null) {
      appLogger.logger.e('编码 AppsFlyer deep link 失败');
      return null;
    }

    final params = AppsFlyerInviteLinkParams(
      channel: _shareChannel,
      campaign: _shareCampaign,
      baseDeepLink: _baseDeepLink,
      customerID: await _resolveCustomerUserId(),
      customParams: {
        'deep_link_value': encodedDeepLink,
        'af_dp': _baseDeepLink,
      },
    );

    final completer = Completer<String?>();
    flyerSdk!.generateInviteLink(
      params,
      (dynamic data) {
        final link = data is Map ? data['userInviteURL'] as String? : null;
        final encodedLink = link != null ? _encodeBase64(link) : null;
        // 生成成功时同时写入明文/原始链接，便于后端复核
        ClientRequest.sendLog({
          "title": "AF 生成邀请链接成功",
          "time": DateTime.now().toIso8601String(),
          "invite_code": uid,
          "link": link,
        });
        if (!completer.isCompleted) {
          completer.complete(encodedLink);
        }
      },
      (dynamic error) {
        ClientRequest.sendLog({
          "title": "AF 生成邀请链接失败",
          "time": DateTime.now().toIso8601String(),
          "invite_code": uid,
          "error": error,
        });
        // 将 AppsFlyer SDK 返回的错误透传给上层，便于提示或重试
        final message = error is Map ? error['error']?.toString() : error?.toString();
        if (!completer.isCompleted) {
          completer.completeError(
            StateError(message ?? 'AppsFlyer generateInviteLink error'),
          );
        }
      },
    );
    return completer.future;
  }

  void _handleDeepLinkResult(DeepLinkResult result) {
    final deepLinkValue = result.deepLink?.deepLinkValue;
    final status = result.status.toString().split('.').last;
    final error = result.error?.toString().split('.').last;
    final inviteUidFromDeepLink = _extractInviteUidFromDeepLinkValue(
      deepLinkValue,
    );

    // 记录原始 deep link 回调数据，方便排查解析流程
    ClientRequest.sendLog({
      "title": "AF SDK触发onDeepLinking回调",
      "time": DateTime.now().toIso8601String(),
      "status": status,
      if (error != null) "error": error,
      "deep_link_value": deepLinkValue,
      "click_event": result.deepLink?.clickEvent,
      "invite_code": inviteUidFromDeepLink,
    });

    if (inviteUidFromDeepLink != null && inviteUidFromDeepLink.isNotEmpty) {
      unawaited(
        _persistInviteUid(
          inviteUidFromDeepLink,
          source: 'deep_linking_$status',
        ),
      );
    }
  }

  String? _extractInviteUidFromPayload(Map<String, dynamic> payload) {
    final deepLinkValue = payload['deep_link_value'];
    if (deepLinkValue is String && deepLinkValue.isNotEmpty) {
      final inviteFromValue = _extractInviteUidFromDeepLinkValue(deepLinkValue);
      if (inviteFromValue != null && inviteFromValue.isNotEmpty) {
        return inviteFromValue;
      }
    }

    for (final key in const [
      'deep_link',
      'deep_link_sub1',
      'deep_link_sub2',
      'af_dp',
    ]) {
      final dynamic raw = payload[key];
      if (raw is String && raw.isNotEmpty) {
        final invite = _extractInviteUidFromUrl(raw);
        if (invite != null && invite.isNotEmpty) {
          return invite;
        }
      }
    }

    return null;
  }

  String? _extractInviteUidFromDeepLinkValue(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    final decoded = _tryDecodeBase64(value);
    if (decoded != null) {
      final invite = _extractInviteUidFromUrl(decoded);
      if (invite != null && invite.isNotEmpty) {
        return invite;
      }
    }
    return _extractInviteUidFromUrl(value);
  }

  String? _extractInviteUidFromUrl(String link) {
    final uri = Uri.tryParse(link);
    if (uri == null) {
      return null;
    }
    final candidate = uri.queryParameters['invite_code'] ?? uri.queryParameters['inviteCode'] ?? uri.queryParameters['invite_uid'] ?? uri.queryParameters['inviteUid'];
    final trimmed = candidate?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }
    return trimmed;
  }

  String? _buildEncodedDeepLink(String uid) {
    final link = '$_baseDeepLink?pname=invitecode&invite_code=$uid&invite_type=1';
    return _encodeBase64(link);
  }

  String? _encodeBase64(String value) {
    try {
      return base64.encode(utf8.encode(value));
    } catch (_) {
      return null;
    }
  }

  String? _tryDecodeBase64(String value) {
    try {
      final normalized = base64.normalize(value);
      final bytes = base64.decode(normalized);
      return utf8.decode(bytes);
    } catch (_) {
      return null;
    }
  }

  Future<void> _persistInviteUid(
    String inviteUid, {
    required String source,
  }) async {
    if (inviteUid.isEmpty) {
      return;
    }
    if (_inviteUid == inviteUid) {
      return;
    }
    _inviteUid = inviteUid;
    await _storage.write(StorageKey.appsFlyerInviteUid, inviteUid);
    // 邀请码一旦落地即写入日志，便于还原用户激活路径
    await ClientRequest.sendLog({
      "title": "AF 邀请码更新",
      "time": DateTime.now().toIso8601String(),
      "source": source,
      "invite_code": inviteUid,
    });
  }

  @override
  void onInit() {
    super.onInit();
    _initFuture ??= _initWhenNetworkReady();
  }

  @override
  void onClose() {
    _clearConnectivityWaiters();
    super.onClose();
  }
}
