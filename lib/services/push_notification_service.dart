import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_apns/flutter_apns.dart';
import 'package:get/get.dart';

import '../constants/app.dart';
import '../constants/storage_keys.dart';
import '../core/error/app_exceptions.dart';
import '../core/http/request/client.dart';
import '../core/http/request/push.dart';
import '../core/logger/app_logger.dart';
import '../core/storage/storage_service.dart';
import '../core/utils/device_info/device_info_utils.dart';
import 'user_service.dart';

class PushNotificationService extends GetxService {
  static PushNotificationService get to =>
      Get.isRegistered<PushNotificationService>()
      ? Get.find<PushNotificationService>()
      : Get.put<PushNotificationService>(
          PushNotificationService(),
          permanent: true,
        );

  final StorageService _storage = StorageService();

  PushConnector? _connector;
  bool _initialized = false;

  final RxnString _token = RxnString();
  final Rxn<ApnsAuthorizationStatus> _authorizationStatus = Rxn();

  String? _lastRegisteredToken;
  String? _lastRegisteredUserId;
  String? _queuedToken;
  String? _queuedUserId;
  bool _queuedForce = false;
  bool _isRegistering = false;
  Worker? _userChangeWorker;

  String? get token => _token.value;

  ApnsAuthorizationStatus? get authorizationStatus =>
      _authorizationStatus.value;

  bool get supported => Platform.isIOS;

  @override
  void onInit() {
    super.onInit();
    if (GetPlatform.isIOS && UserService.to.isLoggedIn.value) {
      init();
    }
  }

  Future<void> init() async {
    try {
      if (_initialized) {
        await _refreshAuthorizationStatus();
        return;
      }

      if (!supported) {
        appLogger.logger.i(
          'PushNotificationService: 平台 ${Platform.operatingSystem} 不支持 APNs',
        );
        ClientRequest.sendLog({
          "title":
              'PushNotificationService: 平台 ${Platform.operatingSystem} 不支持 APNs',
          "time": DateTime.now().toIso8601String(),
        });
        _initialized = true;
        return;
      }

      _connector = createPushConnector();
      if (_connector == null) {
        appLogger.logger.w('PushNotificationService: PushConnector 创建失败');
        ClientRequest.sendLog({
          "title": 'PushNotificationService: PushConnector 创建失败',
          "time": DateTime.now().toIso8601String(),
        });
        _initialized = true;
        return;
      }

      final storedToken = _storage.read<String>(StorageKey.apnsDeviceToken);
      if (storedToken?.isNotEmpty ?? false) {
        _token.value = storedToken;
      }

      await _connector!.configure(
        onMessage: _handleRemoteMessage,
        onLaunch: _handleRemoteMessage,
        onResume: _handleRemoteMessage,
      );

      if (_connector is ApnsPushConnector) {
        final apnsConnector = _connector as ApnsPushConnector;
        apnsConnector.shouldPresent = (message) async {
          appLogger.logger.i('收到前台推送: ${message.payload}');
          ClientRequest.sendLog({
            "title": '收到前台推送: ${message.payload}',
            "time": DateTime.now().toIso8601String(),
          });
          return false;
        };
      }

      _connector!.token.addListener(_handleTokenChanged);
      _connector!.isDisabledByUser.addListener(_handleAuthorizationChanged);

      _listenUserChanges();

      await _refreshAuthorizationStatus();
      await _autoRequestAuthorization();

      final currentToken = _token.value;
      if (currentToken != null && currentToken.isNotEmpty) {
        unawaited(_registerPushToken(currentToken, force: true));
      }

      _initialized = true;
    } catch (e, s) {
      appLogger.logger.e(
        'PushNotificationService 初始化失败',
        error: e,
        stackTrace: s,
      );
      ClientRequest.sendLog({
        "title": 'PushNotificationService 初始化失败',
        "time": DateTime.now().toIso8601String(),
        "error": e.toString(),
        "stackTrace": s.toString(),
      });
    }
  }

  Future<Map<String, dynamic>> fetchPushInfo() async {
    if (!supported || _connector == null) {
      return {
        'supported': false,
        'platform': Platform.operatingSystem,
        'status': ApnsAuthorizationStatus.unsupported.name,
        'token': null,
        'isDisabledByUser': true,
      };
    }

    await _refreshAuthorizationStatus();

    return {
      'supported': true,
      'platform': 'ios',
      'status':
          (_authorizationStatus.value ?? ApnsAuthorizationStatus.notDetermined)
              .name,
      'token': _token.value,
      'isDisabledByUser': _connector!.isDisabledByUser.value,
    };
  }

  Future<Map<String, dynamic>> requestAuthorization() async {
    if (!supported || _connector == null) {
      return {
        'supported': false,
        'granted': false,
        'status': ApnsAuthorizationStatus.unsupported.name,
        'token': null,
        'isDisabledByUser': true,
      };
    }

    final granted = await _autoRequestAuthorization(forcePrompt: true);

    return {
      'supported': true,
      'granted': granted,
      'status':
          (_authorizationStatus.value ?? ApnsAuthorizationStatus.unsupported)
              .name,
      'token': _token.value,
      'isDisabledByUser': _connector!.isDisabledByUser.value,
    };
  }

  Future<bool> syncPushToken({bool force = false}) async {
    final currentToken = _token.value;
    if (currentToken == null || currentToken.isEmpty) {
      appLogger.logger.w('PushNotificationService: 当前暂无可上报的 APNs token');
      ClientRequest.sendLog({
        "title": 'PushNotificationService: 当前暂无可上报的 APNs token',
        "time": DateTime.now().toIso8601String(),
      });
      return false;
    }
    await _registerPushToken(currentToken, force: force);
    return true;
  }

  Future<bool> _autoRequestAuthorization({bool forcePrompt = false}) async {
    final connector = _connector;
    if (connector is! ApnsPushConnector) {
      if (forcePrompt) {
        connector?.requestNotificationPermissions();
      }
      return false;
    }

    final currentStatus =
        _authorizationStatus.value ?? ApnsAuthorizationStatus.notDetermined;
    final isDisabled = connector.isDisabledByUser.value == true;
    final hasToken = connector.token.value?.isNotEmpty == true;

    final shouldPrompt =
        forcePrompt ||
        currentStatus == ApnsAuthorizationStatus.notDetermined ||
        currentStatus == ApnsAuthorizationStatus.denied ||
        isDisabled ||
        !hasToken;

    bool granted =
        currentStatus == ApnsAuthorizationStatus.authorized && hasToken;

    if (shouldPrompt) {
      granted = await connector.requestNotificationPermissions(
        const IosNotificationSettings(alert: true, badge: true, sound: true),
      );
      if (!granted) {
        appLogger.logger.w('PushNotificationService: 用户未授予推送权限');
        ClientRequest.sendLog({
          "title": 'PushNotificationService: 用户未授予推送权限',
          "time": DateTime.now().toIso8601String(),
        });
      }
    }

    final status = await connector.getAuthorizationStatus();
    _authorizationStatus.value = status;

    final newToken = connector.token.value;
    if (newToken != null && newToken.isNotEmpty) {
      _updateToken(newToken);
      unawaited(_registerPushToken(newToken));
    }

    return status == ApnsAuthorizationStatus.authorized &&
        connector.token.value?.isNotEmpty == true;
  }

  void _handleTokenChanged() {
    final newToken = _connector?.token.value;
    if (newToken == null || newToken.isEmpty) {
      appLogger.logger.w('PushNotificationService: 收到空的 APNs token');
      ClientRequest.sendLog({
        "title": 'PushNotificationService: 收到空的 APNs token',
        "time": DateTime.now().toIso8601String(),
      });
      return;
    }
    if (_token.value == newToken) {
      return;
    }
    appLogger.logger.i('PushNotificationService: APNs token 更新');
    ClientRequest.sendLog({
      "title": 'PushNotificationService: APNs token 更新',
      "time": DateTime.now().toIso8601String(),
    });
    _updateToken(newToken);
    unawaited(_registerPushToken(newToken));
  }

  void _updateToken(String tokenValue) {
    _token.value = tokenValue;
    unawaited(_storage.write(StorageKey.apnsDeviceToken, tokenValue));
  }

  void _handleAuthorizationChanged() {
    final disabled = _connector?.isDisabledByUser.value;
    appLogger.logger.i('PushNotificationService: 用户推送开关变更 -> $disabled');
    ClientRequest.sendLog({
      "title": 'PushNotificationService: 用户推送开关变更 -> $disabled',
      "time": DateTime.now().toIso8601String(),
    });
    unawaited(() async {
      await _refreshAuthorizationStatus();
      final current = _token.value;
      if (current != null && current.isNotEmpty) {
        await _registerPushToken(current, force: true);
      }
    }());
  }

  Future<void> _registerPushToken(String token, {bool force = false}) async {
    if (!supported) return;

    final uid = _resolveUserId();
    if (!force &&
        token == _lastRegisteredToken &&
        uid == _lastRegisteredUserId) {
      return;
    }

    if (_isRegistering) {
      _queuedToken = token;
      _queuedUserId = uid;
      _queuedForce = force || _queuedForce;
      return;
    }

    await _performRegister(token, uid);

    while (true) {
      final nextToken = _queuedToken;
      final nextUserId = _queuedUserId;
      final nextForce = _queuedForce;
      _queuedToken = null;
      _queuedUserId = null;
      _queuedForce = false;

      if (nextToken == null || nextUserId == null) {
        break;
      }
      if (!nextForce &&
          nextToken == _lastRegisteredToken &&
          nextUserId == _lastRegisteredUserId) {
        continue;
      }
      await _performRegister(nextToken, nextUserId);
    }
  }

  Future<void> _performRegister(String token, String uid) async {
    _isRegistering = true;
    try {
      final deviceInfo =
          DeviceInfoUtils.allDeviceInfo ??
          await DeviceInfoUtils.getAllDeviceInfo();
      final appName = AppConstants.pushAppName;
      final model = deviceInfo.deviceModel;
      final deviceId = deviceInfo.udid;
      final platformCode = Platform.isIOS ? 1 : (Platform.isAndroid ? 2 : 0);
      final pushType = kReleaseMode ? 1 : 4;

      await PushRequest.register(
        deviceId: deviceId,
        app: appName,
        model: model,
        platform: platformCode,
        version: 1000,
        id: uid,
        pushType: pushType,
        token: token,
      );
      appLogger.logger.i('PushNotificationService: 推送注册成功');
      ClientRequest.sendLog({
        "title": 'PushNotificationService: 推送注册成功',
        "time": DateTime.now().toIso8601String(),
      });

      _lastRegisteredToken = token;
      _lastRegisteredUserId = uid;
      appLogger.logger.i(
        'PushNotificationService: 推送注册成功 uid=$uid type=$pushType',
      );
    } on ServerException catch (e) {
      appLogger.logger.e('PushNotificationService: 推送注册失败', error: e);
      ClientRequest.sendLog({
        "title": 'PushNotificationService: 推送注册失败',
        "time": DateTime.now().toIso8601String(),
        "error": e.toString(),
      });
    } catch (e, s) {
      appLogger.logger.e(
        'PushNotificationService: 推送注册失败',
        error: e,
        stackTrace: s,
      );
      ClientRequest.sendLog({
        "title": 'PushNotificationService: 推送注册失败',
        "time": DateTime.now().toIso8601String(),
        "error": e.toString(),
        "stackTrace": s.toString(),
      });
    } finally {
      _isRegistering = false;
    }
  }

  String _resolveUserId() {
    if (Get.isRegistered<UserService>()) {
      final service = UserService.to;
      if (service.isLoggedIn.value && service.uid != null) {
        return service.uid!.toString();
      }
    }
    return '0';
  }

  void _listenUserChanges() {
    if (!Get.isRegistered<UserService>()) {
      return;
    }
    _userChangeWorker ??= ever<bool>(UserService.to.isLoggedIn, (isLoggedIn) {
      if (!isLoggedIn) return;
      final current = _token.value;
      if (current != null && current.isNotEmpty) {
        unawaited(_registerPushToken(current, force: true));
      }
    });
  }

  Future<void> _refreshAuthorizationStatus() async {
    if (_connector is! ApnsPushConnector) {
      _authorizationStatus.value = ApnsAuthorizationStatus.unsupported;
      return;
    }
    final apnsConnector = _connector as ApnsPushConnector;
    final status = await apnsConnector.getAuthorizationStatus();
    _authorizationStatus.value = status;
    appLogger.logger.d('PushNotificationService: 当前 APNs 授权状态 ${status.name}');
    ClientRequest.sendLog({
      "title": 'PushNotificationService: 当前 APNs 授权状态 ${status.name}',
      "time": DateTime.now().toIso8601String(),
    });
  }

  Future<void> _handleRemoteMessage(RemoteMessage message) async {
    final data = message.data;
    appLogger.logger.i(
      'PushNotificationService: 收到推送消息 data=$data messageId=${message.messageId}',
    );
    ClientRequest.sendLog({
      "title":
          'PushNotificationService: 收到推送消息 data=$data messageId=${message.messageId}',
      "time": DateTime.now().toIso8601String(),
    });
  }

  @override
  void onClose() {
    _connector?.token.removeListener(_handleTokenChanged);
    _connector?.isDisabledByUser.removeListener(_handleAuthorizationChanged);
    _userChangeWorker?.dispose();
    _connector?.dispose();
    super.onClose();
  }
}
