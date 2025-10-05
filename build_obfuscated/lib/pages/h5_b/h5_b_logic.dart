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
    65,
    76,
    126,
    62,
    226,
    68,
    110,
    137,
    61,
    167,
    53,
    142,
    107,
    154,
    200,
    15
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

class tMEKRwbKeCDF extends GetxController {
  final RxBool isLoading = false.obs;
  final RxInt progress = 0.obs;

  String get systemVersion =>
      t18R1jbOQRX.allDeviceInfo?.iosInfo?.systemVersion ?? '';

  String get uuid => t18R1jbOQRX.allDeviceInfo?.udid ?? '';

  // String get baseUrl => 'https://testapp5.mottomeet.com/#/';
  String get baseUrl => _obfStr(<int>[
        187,
        37,
        125,
        248,
        248,
        59,
        249,
        212,
        88,
        158,
        195,
        130
      ], <int>[
        103,
        14,
        42,
        230,
        213,
        64,
        116,
        95,
        111,
        246,
        245,
        209,
        209,
        82,
        118,
        108,
        43,
        37,
        114,
        138,
        175,
        239,
        150,
        64,
        4,
        12,
        93,
        189,
        0,
        44,
        155
      ], <int>[
        253,
        3,
        44,
        78,
        104,
        125,
        84,
        46,
        108,
        249,
        174,
        200,
        79,
        113,
        155,
        4
      ]);

  // 固定 URL
  String get fixedUrl =>
      '$baseUrl?id=${tL4btwbgMsml.to.uid}&cc=TG000009999&cv=MOTOMEET1.1.00_Iphone&dev_name=iPhone&osversion=$systemVersion&ik_appid=aXBhcnR5Ok1PVE9NRUVU&uuid=$uuid&sid=${tL4btwbgMsml.to.session}&uid=${tL4btwbgMsml.to.uid}&is_flutter=1';

  late InAppWebViewSettings webViewSettings;
  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    _mTnsmybd8GAc();
    _mJ0QK77qadK();
  }

  /// 初始化 WebView 配置选项
  void _mTnsmybd8GAc() {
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
  Future<void> _mJ0QK77qadK() async {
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
  void onWebViewCreated(InAppWebViewController pp8OwOcdmjV) {
    webViewController = pp8OwOcdmjV;
    pp8OwOcdmjV.addJavaScriptHandler(
      handlerName: _obfStr(<int>[
        241,
        34,
        33,
        124,
        149,
        21,
        184,
        181,
        212,
        50,
        176,
        236
      ], <int>[
        202,
        73,
        59,
        213,
        192,
        77,
        137,
        94,
        130,
        139,
        198,
        229,
        255
      ], <int>[
        192,
        23,
        105,
        180,
        245,
        183,
        156,
        62,
        219,
        235,
        229,
        34,
        206,
        96,
        41,
        28
      ]),
      callback: (p1z6fHbcoxSo) async {
        vv2M49bh76Ol.d('getPermission data: $p1z6fHbcoxSo');
        for (var item in p1z6fHbcoxSo) {
          if (item ==
              _obfStr(<int>[
                201,
                100,
                63,
                123,
                7,
                235,
                73,
                152,
                107,
                163,
                29,
                201
              ], <int>[
                58,
                230,
                86,
                95,
                176,
                128
              ], <int>[
                48,
                223,
                238,
                249,
                13,
                224,
                90,
                162,
                137,
                73,
                188,
                101,
                136,
                249,
                53,
                73
              ])) {
            final lPc5xSbjQudm = await Permission.camera.request();
            vv2M49bh76Ol.d('camera result: $lPc5xSbjQudm');
            if (lPc5xSbjQudm.isGranted) {
              return 1;
            } else {
              return 0;
            }
          } else if (item ==
              _obfStr(<int>[
                188,
                141,
                116,
                254,
                120,
                181,
                34,
                217,
                25,
                67,
                244,
                102
              ], <int>[
                122,
                112,
                205,
                186,
                225,
                175,
                199,
                219,
                207,
                23
              ], <int>[
                168,
                37,
                78,
                0,
                0,
                211,
                242,
                245,
                238,
                152,
                171,
                9,
                205,
                191,
                101,
                116
              ])) {
            final l3GtdCH6MYib = await Permission.microphone.request();
            vv2M49bh76Ol.d('microphone result: $l3GtdCH6MYib');
            if (l3GtdCH6MYib.isGranted) {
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
  void onLoadStart(InAppWebViewController pKXLIPDBpGfb, Uri? pRUaC9WQDKN) {
    isLoading.value = true;
    progress.value = 0;
  }

  /// 页面加载完成
  void onLoadStop(InAppWebViewController pwFtVDbZIPidb, Uri? pCrS5HbccXPab) {
    isLoading.value = false;
    progress.value = 100;
  }

  /// 加载进度变化
  void onProgressChanged(InAppWebViewController pEBOdIsk2v4, int pi8EFdb46aXK) {
    this.progress.value = pi8EFdb46aXK;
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
