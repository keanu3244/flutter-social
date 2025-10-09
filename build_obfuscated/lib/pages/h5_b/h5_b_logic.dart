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
    67,
    252,
    136,
    102,
    204,
    206,
    191,
    254,
    115,
    215,
    162,
    67,
    89,
    191,
    32,
    148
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

class tDvqVwbbbNyj extends GetxController {
  final RxBool isLoading = false.obs;
  final RxInt progress = 0.obs;

  String get systemVersion =>
      tRdQJ55qzsjb.allDeviceInfo?.iosInfo?.systemVersion ?? '';

  String get uuid => tRdQJ55qzsjb.allDeviceInfo?.udid ?? '';

  // String get baseUrl => 'https://testapp5.mottomeet.com/#/';
  String get baseUrl => _obfStr(<int>[
        143,
        8,
        114,
        152,
        233,
        230,
        6,
        15,
        177,
        11,
        216,
        14
      ], <int>[
        106,
        241,
        80,
        17,
        208,
        184,
        233,
        90,
        196,
        239,
        215,
        83,
        61,
        13,
        22,
        84,
        20,
        97,
        37,
        5,
        51,
        20,
        15,
        194,
        66,
        33,
        205,
        42,
        73,
        190,
        105
      ], <int>[
        144,
        241,
        101,
        59,
        10,
        25,
        24,
        175,
        204,
        27,
        236,
        149,
        169,
        30,
        228,
        193
      ]);

  // 固定 URL
  String get fixedUrl =>
      '$baseUrl?id=${tM1PembQ6SFA.to.uid}&cc=TG000009999&cv=MOTOMEET1.1.00_Iphone&dev_name=iPhone&osversion=$systemVersion&ik_appid=aXBhcnR5Ok1PVE9NRUVU&uuid=$uuid&sid=${tM1PembQ6SFA.to.session}&uid=${tM1PembQ6SFA.to.uid}&is_flutter=1';

  late InAppWebViewSettings webViewSettings;
  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    _mQjcxGbJw6xB();
    _mpUyjgMvwuJ();
  }

  /// 初始化 WebView 配置选项
  void _mQjcxGbJw6xB() {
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
  Future<void> _mpUyjgMvwuJ() async {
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
  void onWebViewCreated(InAppWebViewController pHfLsLPEOcB) {
    webViewController = pHfLsLPEOcB;
    pHfLsLPEOcB.addJavaScriptHandler(
      handlerName: _obfStr(<int>[
        158,
        91,
        143,
        204,
        25,
        81,
        120,
        208,
        231,
        13,
        11,
        180
      ], <int>[
        210,
        11,
        203,
        69,
        82,
        168,
        215,
        145,
        133,
        71,
        184,
        239,
        216
      ], <int>[
        13,
        102,
        31,
        48,
        9,
        225,
        138,
        66,
        18,
        59,
        42,
        173,
        250,
        172,
        234,
        128
      ]),
      callback: (pjwqIncqzPhfb) async {
        vQN4V4bC0alI.d('getPermission data: $pjwqIncqzPhfb');
        for (var item in pjwqIncqzPhfb) {
          if (item ==
              _obfStr(<int>[
                93,
                38,
                197,
                149,
                159,
                191,
                83,
                15,
                149,
                6,
                103,
                96
              ], <int>[
                161,
                34,
                153,
                87,
                10,
                238
              ], <int>[
                108,
                251,
                48,
                176,
                70,
                124,
                216,
                192,
                125,
                201,
                167,
                195,
                230,
                153,
                179,
                224
              ])) {
            final ljNwLVb2wWwU = await Permission.camera.request();
            vQN4V4bC0alI.d('camera result: $ljNwLVb2wWwU');
            if (ljNwLVb2wWwU.isGranted) {
              return 1;
            } else {
              return 0;
            }
          } else if (item ==
              _obfStr(<int>[
                134,
                148,
                107,
                198,
                246,
                141,
                204,
                206,
                187,
                25,
                32,
                216
              ], <int>[
                109,
                240,
                75,
                213,
                185,
                218,
                56,
                147,
                143,
                121
              ], <int>[
                230,
                228,
                1,
                202,
                130,
                117,
                240,
                11,
                108,
                217,
                169,
                98,
                178,
                52,
                234,
                183
              ])) {
            final lNXJ4U5rkRK = await Permission.microphone.request();
            vQN4V4bC0alI.d('microphone result: $lNXJ4U5rkRK');
            if (lNXJ4U5rkRK.isGranted) {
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
  void onLoadStart(InAppWebViewController pH3bGr5iHFab, Uri? pl0kojb6jN5l) {
    isLoading.value = true;
    progress.value = 0;
  }

  /// 页面加载完成
  void onLoadStop(InAppWebViewController pecEj1bkAGUR, Uri? pQGdn9bsKjHM) {
    isLoading.value = false;
    progress.value = 100;
  }

  /// 加载进度变化
  void onProgressChanged(InAppWebViewController pvRDuF8Kwvy, int pdQWCTySXk7) {
    this.progress.value = pdQWCTySXk7;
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
