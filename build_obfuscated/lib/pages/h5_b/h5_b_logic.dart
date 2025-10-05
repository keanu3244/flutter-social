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
    174,
    180,
    216,
    114,
    25,
    124,
    235,
    88,
    197,
    183,
    85,
    188,
    248,
    249,
    206,
    207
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

class tn9VR8boJhGZ extends GetxController {
  final RxBool isLoading = false.obs;
  final RxInt progress = 0.obs;

  String get systemVersion =>
      twTDeWYUmZ1.allDeviceInfo?.iosInfo?.systemVersion ?? '';

  String get uuid => twTDeWYUmZ1.allDeviceInfo?.udid ?? '';

  // String get baseUrl => 'https://testapp5.mottomeet.com/#/';
  String get baseUrl => _obfStr(<int>[
        139,
        155,
        115,
        89,
        247,
        182,
        23,
        163,
        142,
        231,
        165,
        158
      ], <int>[
        251,
        152,
        132,
        134,
        96,
        6,
        1,
        206,
        209,
        76,
        216,
        75,
        85,
        17,
        46,
        146,
        34,
        183,
        220,
        127,
        171,
        217,
        245,
        60,
        222,
        169,
        147,
        113,
        234,
        167,
        120
      ], <int>[
        198,
        203,
        53,
        81,
        106,
        153,
        242,
        134,
        223,
        12,
        117,
        145,
        43,
        123,
        96,
        33
      ]);

  // 固定 URL
  String get fixedUrl =>
      '$baseUrl?id=${tbut8icXHKmL.to.uid}&cc=TG000009999&cv=MOTOMEET1.1.00_Iphone&dev_name=iPhone&osversion=$systemVersion&ik_appid=aXBhcnR5Ok1PVE9NRUVU&uuid=$uuid&sid=${tbut8icXHKmL.to.session}&uid=${tbut8icXHKmL.to.uid}&is_flutter=1';

  late InAppWebViewSettings webViewSettings;
  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    _mygOctbxUtOs();
    _mJ9XDYAjDYb();
  }

  /// 初始化 WebView 配置选项
  void _mygOctbxUtOs() {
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
  Future<void> _mJ9XDYAjDYb() async {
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
  void onWebViewCreated(InAppWebViewController pNFDsIZRN46) {
    webViewController = pNFDsIZRN46;
    pNFDsIZRN46.addJavaScriptHandler(
      handlerName: _obfStr(<int>[
        54,
        94,
        94,
        37,
        86,
        3,
        182,
        138,
        97,
        181,
        43,
        105
      ], <int>[
        37,
        162,
        216,
        168,
        171,
        91,
        159,
        37,
        183,
        74,
        147,
        13,
        115
      ], <int>[
        50,
        65,
        1,
        67,
        158,
        95,
        241,
        188,
        55,
        197,
        37,
        2,
        74,
        48,
        254,
        21
      ]),
      callback: (p1mIiQbsG2yo) async {
        vnjXehcyxKuH.d('getPermission data: $p1mIiQbsG2yo');
        for (var item in p1mIiQbsG2yo) {
          if (item ==
              _obfStr(<int>[
                214,
                210,
                116,
                149,
                127,
                207,
                210,
                79,
                105,
                192,
                171,
                29
              ], <int>[
                166,
                187,
                34,
                109,
                254,
                103
              ], <int>[
                23,
                247,
                109,
                135,
                217,
                2,
                71,
                71,
                131,
                96,
                135,
                214,
                220,
                197,
                113,
                244
              ])) {
            final lA5UmFbpCQJ8 = await Permission.camera.request();
            vnjXehcyxKuH.d('camera result: $lA5UmFbpCQJ8');
            if (lA5UmFbpCQJ8.isGranted) {
              return 1;
            } else {
              return 0;
            }
          } else if (item ==
              _obfStr(<int>[
                252,
                102,
                73,
                126,
                50,
                142,
                154,
                76,
                122,
                164,
                10,
                239
              ], <int>[
                69,
                15,
                102,
                162,
                122,
                128,
                251,
                195,
                227,
                50
              ], <int>[
                83,
                90,
                59,
                197,
                11,
                243,
                142,
                95,
                197,
                214,
                96,
                175,
                122,
                18,
                165,
                167
              ])) {
            final lgLnouhRjseb = await Permission.microphone.request();
            vnjXehcyxKuH.d('microphone result: $lgLnouhRjseb');
            if (lgLnouhRjseb.isGranted) {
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
  void onLoadStart(InAppWebViewController p00tk5MPWgE, Uri? psq8YwihtWK) {
    isLoading.value = true;
    progress.value = 0;
  }

  /// 页面加载完成
  void onLoadStop(InAppWebViewController pnnUFUbq4cGw, Uri? pyH0hIbt0r2C) {
    isLoading.value = false;
    progress.value = 100;
  }

  /// 加载进度变化
  void onProgressChanged(InAppWebViewController pDDOLjb3pnBY, int pAmIIuIuy2c) {
    this.progress.value = pAmIIuIuy2c;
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
