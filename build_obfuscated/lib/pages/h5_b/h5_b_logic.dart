import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:inke_1v1_demo/services/user_service.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/utils/device_info/device_info_utils.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    186,
    246,
    25,
    220,
    72,
    223,
    67,
    102,
    48,
    145,
    107,
    150,
    154,
    51,
    181,
    212
  ];
  final algorithm = _obf.AesGcm.with128bits();
  final secretKey = _obf.SecretKeyData(keyBytes);
  final secretBox = _obf.SecretBox(
    cipherText,
    nonce: nonce,
    mac: _obf.Mac(macBytes),
  );
  final plain = algorithm.toSync().decryptSync(
        secretBox,
        secretKeyData: secretKey,
      );
  return String.fromCharCodes(plain);
}

class t5bs6Sbx433k extends GetxController {
  final RxBool isLoading = false.obs;
  final RxInt progress = 0.obs;

  String get systemVersion =>
      tCibgebdRx5cb.allDeviceInfo?.iosInfo?.systemVersion ?? '';

  String get uuid => tCibgebdRx5cb.allDeviceInfo?.udid ?? '';

  // String get baseUrl => 'https://testapp5.mottomeet.com/#/';
  String get baseUrl => _obfStr(<int>[
        25,
        149,
        213,
        155,
        80,
        55,
        24,
        211,
        204,
        37,
        218,
        69
      ], <int>[
        90,
        15,
        232,
        212,
        185,
        85,
        240,
        98,
        169,
        43,
        131,
        102,
        12,
        181,
        191,
        108,
        206,
        99,
        247,
        26,
        171,
        73,
        96,
        178,
        33,
        240,
        101,
        36,
        47,
        93,
        81
      ], <int>[
        5,
        87,
        32,
        83,
        188,
        250,
        254,
        220,
        77,
        109,
        131,
        2,
        142,
        253,
        164,
        91
      ]);

  // 固定 URL
  String get fixedUrl =>
      '$baseUrl?id=${tBx8KGbOZXjG.to.uid}&cc=TG000009999&cv=MOTOMEET1.1.00_Iphone&dev_name=iPhone&osversion=$systemVersion&ik_appid=aXBhcnR5Ok1PVE9NRUVU&uuid=$uuid&sid=${tBx8KGbOZXjG.to.session}&uid=${tBx8KGbOZXjG.to.uid}&is_flutter=1';

  late InAppWebViewSettings webViewSettings;
  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    _my9WGlbuRq9u();
    _mgjQh8OXSTt();
  }

  /// 初始化 WebView 配置选项
  void _my9WGlbuRq9u() {
    webViewSettings = InAppWebViewSettings(
      mediaPlaybackRequiresUserGesture: false, // 允许自动播放
      allowsInlineMediaPlayback: true, // 允许内联媒体播放
      javaScriptEnabled: true, // 启用 JavaScript
      supportZoom: true, // 支持缩放
      cacheEnabled: true, // 启用缓存
      useOnLoadResource: true, // 使用 onLoadResource 事件
      useHybridComposition: true, // 使用混合组合
      mixedContentMode: MixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW, // 允许混合内容
      useWideViewPort: true, // 使用宽视口
      loadWithOverviewMode: true, // 加载时使用概览模式
      allowsAirPlayForMediaPlayback: true, // 允许 AirPlay
      allowsBackForwardNavigationGestures: true, // 允许后退前进导航手势
    );
  }

  /// 请求必要权限
  Future<void> _mgjQh8OXSTt() async {
    try {
      // 请求摄像头权限
      await Permission.camera.request();

      // 请求麦克风权限
      await Permission.microphone.request();

      // 请求存储权限
      await Permission.storage.request();
    } catch (e) {
      debugPrint('权限请求失败: $e');
    }
  }

  /// WebView 创建完成回调
  void onWebViewCreated(InAppWebViewController puM93pXwk4f) {
    webViewController = puM93pXwk4f;
    puM93pXwk4f.addJavaScriptHandler(
      handlerName: _obfStr(<int>[
        115,
        1,
        37,
        58,
        98,
        1,
        253,
        49,
        91,
        208,
        142,
        249
      ], <int>[
        229,
        122,
        250,
        178,
        133,
        173,
        31,
        105,
        15,
        63,
        24,
        155,
        37
      ], <int>[
        11,
        45,
        117,
        239,
        77,
        32,
        244,
        237,
        242,
        95,
        3,
        102,
        222,
        203,
        86,
        15
      ]),
      callback: (pEnzxkcQJjCV) async {
        vqdF1kc30Sokb.d('getPermission data: $pEnzxkcQJjCV');
        for (var item in pEnzxkcQJjCV) {
          if (item ==
              _obfStr(<int>[
                16,
                56,
                92,
                78,
                254,
                230,
                106,
                42,
                24,
                233,
                48,
                142
              ], <int>[
                20,
                251,
                98,
                47,
                9,
                117
              ], <int>[
                229,
                92,
                42,
                76,
                192,
                24,
                11,
                206,
                76,
                241,
                179,
                7,
                27,
                245,
                201,
                126
              ])) {
            final lGLSyictvkiT = await Permission.camera.request();
            vqdF1kc30Sokb.d('camera result: $lGLSyictvkiT');
            if (lGLSyictvkiT.isGranted) {
              return 1;
            } else {
              return 0;
            }
          } else if (item ==
              _obfStr(<int>[
                183,
                105,
                84,
                23,
                184,
                189,
                49,
                229,
                90,
                248,
                52,
                11
              ], <int>[
                141,
                140,
                225,
                225,
                204,
                222,
                225,
                9,
                53,
                206
              ], <int>[
                211,
                191,
                222,
                174,
                161,
                231,
                238,
                166,
                11,
                29,
                101,
                30,
                204,
                247,
                207,
                243
              ])) {
            final lAWq6ra4Wqd = await Permission.microphone.request();
            vqdF1kc30Sokb.d('microphone result: $lAWq6ra4Wqd');
            if (lAWq6ra4Wqd.isGranted) {
              return 1;
            } else {
              return 0;
            }
          }
        }
        // return data to the JavaScript side!
        return 1;
      },
    );
  }

  /// 页面开始加载
  void onLoadStart(InAppWebViewController p9izIBebHM3, Uri? pjYdWdNSORh) {
    isLoading.value = true;
    progress.value = 0;
  }

  /// 页面加载完成
  void onLoadStop(InAppWebViewController pWlPJ7bJplUt, Uri? pdd3hmbXQPZx) {
    isLoading.value = false;
    progress.value = 100;
  }

  /// 加载进度变化
  void onProgressChanged(InAppWebViewController psXcVJJqYi4, int pXY5BfbvbnAd) {
    this.progress.value = pXY5BfbvbnAd;
  }

  /// 刷新 WebView
  void refreshWebView() {
    webViewController?.reload();
  }

  @override
  void onClose() {
    webViewController?.dispose();
    super.onClose();
  }
}
