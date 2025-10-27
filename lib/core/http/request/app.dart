import '../../../data/models/anchor_models.dart';
import '../../../data/models/app_models.dart';
import '../../../data/models/common_models.dart';
import '../http_client.dart';
import '../endpoints.dart';

/// 应用相关接口
class AppRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 文本翻译
  static Future<TranslateGetResponseData> translate({
    required List<String> texts,
    String? sourceLang,
    required String targetLang,
    String? msgId,
  }) async {
    return _httpClient.postDataOrThrow<TranslateGetResponseData>(
      AppEndpoints.translate,
      data: {
        'texts': texts,
        if (sourceLang != null) 'sourceLang': sourceLang,
        'targetLang': targetLang,
        if (msgId != null) 'msg_id': msgId,
      },
      fromJson: (d) =>
          TranslateGetResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 上报用户心跳，维持在线状态
  static Future<HeartbeatResponseData> heartbeat({
    String? gender,
    String? lcaCoun,
    String? lcaLang,
    String? mod,
  }) async {
    return _httpClient.postDataOrThrow<HeartbeatResponseData>(
      AppEndpoints.heartbeat,
      queryParameters: {
        if (gender != null) 'gender': gender,
        if (lcaCoun != null) 'lca_coun': lcaCoun,
        if (lcaLang != null) 'lca_lang': lcaLang,
        if (mod != null) 'mod': mod,
      },
      fromJson: HeartbeatResponseData.fromJson,
    );
  }

  /// 获取 APP 配置
  static Future<AppConfigData> getAppConfig() async {
    return _httpClient.getDataOrThrow<AppConfigData>(
      AppEndpoints.appConfig,
      fromJson: (d) => AppConfigData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 上报速配行为
  static Future<TranslateGetResponseData> reportUserBehavior({
    required int actionType,
    required int pairUid,
    required int uid,
  }) async {
    return _httpClient.postDataOrThrow<TranslateGetResponseData>(
      AppEndpoints.userBehaviorReport,
      data: {'action_type': actionType, 'pair_uid': pairUid, 'uid': uid},
      fromJson: (d) =>
          TranslateGetResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  static Future<GetActivityConfigResponseData> getActivityConfig({
    required BannerResourceType type,
  }) async {
    return _httpClient.postDataOrThrow<GetActivityConfigResponseData>(
      AppEndpoints.activityConfig,
      data: {'type': type.code},
      fromJson: (d) =>
          GetActivityConfigResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 业务埋点上报
  static Future<EmptyResponse> postCoreBusinessPoint({
    Map<String, dynamic>? payload,
  }) async {
    return _httpClient.postDataOrThrow<EmptyResponse>(
      AppEndpoints.coreBusinessPoint,
      data: payload ?? const <String, dynamic>{},
      fromJson: EmptyResponse.fromJson,
    );
  }

  /// 获取 Joy token
  static Future<JoyTokenResponse> getJoyToken({
    required int uid,
    required String joyName,
    required String rechargeUrl,
  }) async {
    return _httpClient.postDataOrThrow<JoyTokenResponse>(
      AppEndpoints.joyToken,
      data: {'uid': uid, 'joy_name': joyName, 'recharge_url': rechargeUrl},
      fromJson: (d) => JoyTokenResponse.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 获取签到信息
  static Future<SignInInfoResponseData> getSignInInfo() async {
    return _httpClient.postDataOrThrow<SignInInfoResponseData>(
      AppEndpoints.signInInfo,
      fromJson: (d) =>
          SignInInfoResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 签到推送通知埋点
  static Future<SignInNotifyResponseData> getSignInNotify() async {
    return _httpClient.postDataOrThrow<SignInNotifyResponseData>(
      AppEndpoints.signInNotify,
      fromJson: SignInNotifyResponseData.fromJson,
    );
  }

  /// 执行签到
  static Future<SignInCompleteResponseData> getSignInComplete() async {
    return _httpClient.postDataOrThrow<SignInCompleteResponseData>(
      AppEndpoints.signInComplete,
      fromJson: (d) =>
          SignInCompleteResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  static Future<WsNodesResponseData> getWsNodes() async {
    return _httpClient.getDataOrThrow<WsNodesResponseData>(
      AppEndpoints.wsNodes,
      fromJson: (d) => WsNodesResponseData.fromJson(
        (d as Map<String, dynamic>? ?? <String, dynamic>{}),
      ),
    );
  }
}
