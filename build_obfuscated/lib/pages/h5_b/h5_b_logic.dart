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
    229,
    81,
    22,
    110,
    224,
    92,
    181,
    63,
    142,
    115,
    2,
    214,
    214,
    181,
    1,
    9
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

class tvxK7CbMcPLg extends GetxController {
  final RxBool isLoading = false.obs;
  final RxInt progress = 0.obs;

  String get systemVersion =>
      t68WxKk1z3K.allDeviceInfo?.iosInfo?.systemVersion ?? '';

  String get uuid => t68WxKk1z3K.allDeviceInfo?.udid ?? '';

  // String get baseUrl => 'https://testapp5.mottomeet.com/#/';
  String get baseUrl => _obfStr(<int>[
        0,
        248,
        141,
        92,
        230,
        33,
        31,
        252,
        231,
        119,
        167,
        198
      ], <int>[
        220,
        251,
        157,
        196,
        180,
        237,
        155,
        117,
        48,
        252,
        112,
        224,
        77,
        114,
        214,
        1,
        240,
        30,
        80,
        102,
        220,
        127,
        247,
        235,
        35,
        47,
        123,
        220,
        6,
        35,
        109
      ], <int>[
        196,
        59,
        14,
        132,
        205,
        241,
        249,
        19,
        7,
        230,
        56,
        75,
        58,
        168,
        89,
        123
      ]);

  // 固定 URL
  String get fixedUrl =>
      '$baseUrl?id=${tGzFj3bvSc8k.to.uid}&cc=TG000009999&cv=MOTOMEET1.1.00_Iphone&dev_name=iPhone&osversion=$systemVersion&ik_appid=aXBhcnR5Ok1PVE9NRUVU&uuid=$uuid&sid=${tGzFj3bvSc8k.to.session}&uid=${tGzFj3bvSc8k.to.uid}&is_flutter=1';

  late InAppWebViewSettings webViewSettings;
  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    _mcVgsrbXSetD();
    _mePyKqw9rGX();
  }

  /// 初始化 WebView 配置选项
  void _mcVgsrbXSetD() {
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
  Future<void> _mePyKqw9rGX() async {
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
  void onWebViewCreated(InAppWebViewController pHW9MlSwpnkb) {
    webViewController = pHW9MlSwpnkb;
    pHW9MlSwpnkb.addJavaScriptHandler(
      handlerName: _obfStr(<int>[
        235,
        126,
        177,
        231,
        39,
        68,
        20,
        228,
        219,
        240,
        107,
        106
      ], <int>[
        224,
        239,
        46,
        79,
        242,
        248,
        165,
        87,
        164,
        160,
        167,
        222,
        67
      ], <int>[
        170,
        143,
        76,
        217,
        87,
        207,
        187,
        89,
        20,
        181,
        184,
        15,
        240,
        252,
        29,
        126
      ]),
      callback: (pIxJZqcA8LDI) async {
        vSHuVqccsSzm.d('getPermission data: $pIxJZqcA8LDI');
        for (var item in pIxJZqcA8LDI) {
          if (item ==
              _obfStr(<int>[
                199,
                190,
                108,
                105,
                89,
                121,
                110,
                87,
                114,
                19,
                129,
                126
              ], <int>[
                111,
                129,
                197,
                102,
                242,
                47
              ], <int>[
                21,
                213,
                198,
                190,
                247,
                68,
                130,
                185,
                237,
                45,
                186,
                239,
                213,
                116,
                121,
                251
              ])) {
            final lWYXDlc1Zbh1 = await Permission.camera.request();
            vSHuVqccsSzm.d('camera result: $lWYXDlc1Zbh1');
            if (lWYXDlc1Zbh1.isGranted) {
              return 1;
            } else {
              return 0;
            }
          } else if (item ==
              _obfStr(<int>[
                94,
                164,
                113,
                144,
                166,
                245,
                98,
                91,
                184,
                210,
                183,
                195
              ], <int>[
                44,
                59,
                220,
                210,
                33,
                20,
                198,
                213,
                159,
                214
              ], <int>[
                124,
                227,
                127,
                143,
                171,
                6,
                225,
                216,
                227,
                153,
                253,
                235,
                17,
                66,
                244,
                192
              ])) {
            final lEuqY88J8s4 = await Permission.microphone.request();
            vSHuVqccsSzm.d('microphone result: $lEuqY88J8s4');
            if (lEuqY88J8s4.isGranted) {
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
  void onLoadStart(InAppWebViewController p1fjRB3M8HJ, Uri? pebHcNxpby) {
    isLoading.value = true;
    progress.value = 0;
  }

  /// 页面加载完成
  void onLoadStop(InAppWebViewController pE45FNbY3Mxs, Uri? pSpGPlbTkB7F) {
    isLoading.value = false;
    progress.value = 100;
  }

  /// 加载进度变化
  void onProgressChanged(InAppWebViewController paXvCxPKJ0p, int pzlf7BajgP8) {
    this.progress.value = pzlf7BajgP8;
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
