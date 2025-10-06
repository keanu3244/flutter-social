import 'dart:async';

import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import 'user_service.dart';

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

class tfMH6GhcU7S extends GetxService {
  static tfMH6GhcU7S get to =>
      Get.isRegistered<tfMH6GhcU7S>() ? Get.find() : Get.put(tfMH6GhcU7S());

  IO.Socket? socket;

  String url = _obfStr(<int>[
    120,
    66,
    95,
    33,
    123,
    115,
    72,
    212,
    117,
    12,
    76,
    214
  ], <int>[
    113,
    43,
    173,
    80,
    121,
    234,
    255,
    165,
    134,
    174,
    175,
    83,
    183,
    71,
    89,
    140,
    200,
    97,
    22,
    128,
    66,
    217,
    51,
    173,
    183,
    67,
    87,
    94
  ], <int>[
    128,
    225,
    38,
    184,
    45,
    99,
    234,
    244,
    74,
    38,
    37,
    112,
    120,
    33,
    172,
    52
  ]);

  /// 连接 socket
  void _mlDOBsxOjkG() {
    if (!tM1PembQ6SFA.to.isLoggedIn) return;
    socket = IO.io(url, {
      'transports': [
        _obfStr(<int>[
          12,
          32,
          63,
          109,
          23,
          67,
          22,
          77,
          7,
          243,
          143,
          110
        ], <int>[
          72,
          194,
          19,
          196,
          81,
          106,
          110,
          255,
          1
        ], <int>[
          89,
          254,
          192,
          19,
          179,
          159,
          161,
          188,
          47,
          88,
          85,
          39,
          148,
          163,
          210,
          127
        ])
      ],
      'autoConnect': true,
      'reconnection': true, // 似乎内部已做重连处理
      "forceNew": true,
    });
    socket?.on(
        _obfStr(<int>[
          159,
          238,
          137,
          225,
          251,
          29,
          18,
          245,
          63,
          223,
          66,
          207
        ], <int>[
          50,
          158,
          161,
          42,
          35,
          133,
          58
        ], <int>[
          217,
          182,
          52,
          100,
          191,
          225,
          190,
          204,
          130,
          226,
          187,
          96,
          243,
          108,
          27,
          76
        ]), (pluth3bAyAe6) {
      vQN4V4bC0alI.i(_obfStr(<int>[
        105,
        34,
        55,
        136,
        118,
        132,
        37,
        26,
        61,
        251,
        193,
        120
      ], <int>[
        254,
        79,
        155,
        121,
        38,
        182,
        29,
        54,
        182,
        41,
        50
      ], <int>[
        84,
        51,
        178,
        83,
        48,
        226,
        130,
        128,
        135,
        244,
        98,
        86,
        189,
        170,
        236,
        42
      ]));
    });
    socket?.onConnect((_pVH4mHJbIaV) {
      vQN4V4bC0alI.i(_obfStr(<int>[
        19,
        106,
        194,
        80,
        106,
        50,
        203,
        183,
        210,
        7,
        10,
        123
      ], <int>[
        80,
        99,
        151,
        162,
        198,
        165,
        103,
        68,
        106,
        93,
        27
      ], <int>[
        249,
        200,
        31,
        223,
        106,
        241,
        170,
        229,
        182,
        7,
        107,
        166,
        79,
        191,
        143,
        78
      ]));
    });
    // 事件处理
    socket?.on(
        _obfStr(<int>[
          55,
          238,
          229,
          27,
          39,
          115,
          3,
          142,
          44,
          129,
          180,
          119
        ], <int>[
          109,
          139,
          56,
          185,
          19,
          51,
          203,
          244,
          150,
          56,
          137,
          116,
          251
        ], <int>[
          82,
          129,
          85,
          122,
          135,
          43,
          51,
          196,
          138,
          59,
          77,
          16,
          6,
          105,
          28,
          233
        ]),
        (ppTWfJy9eA6) {});
    socket?.on(
        _obfStr(<int>[
          11,
          15,
          214,
          71,
          244,
          24,
          207,
          92,
          22,
          251,
          139,
          84
        ], <int>[
          171,
          52,
          82,
          133,
          68,
          197,
          0,
          112,
          6,
          43,
          186,
          143
        ], <int>[
          75,
          174,
          48,
          133,
          12,
          64,
          146,
          83,
          76,
          110,
          169,
          22,
          48,
          79,
          70,
          38
        ]),
        (puz3nlbXWTCA) {});

    socket?.onConnectError((pza5VtbRfPRi) {
      vQN4V4bC0alI.e({"socket 连接错误": pza5VtbRfPRi});
    });

    socket?.onDisconnect((_pTNEYtbDYt06) {
      vQN4V4bC0alI.e(_obfStr(<int>[
        87,
        234,
        181,
        83,
        29,
        227,
        226,
        240,
        12,
        72,
        127,
        245
      ], <int>[
        148,
        208,
        158,
        164,
        78,
        144,
        235,
        27,
        155,
        240,
        189
      ], <int>[
        165,
        8,
        2,
        130,
        51,
        52,
        27,
        106,
        67,
        29,
        68,
        167,
        24,
        140,
        90,
        184
      ]));
    });
  }

  Future<void> init() async {
    // _connectSocket();
  }

  /// 退出socket
  logout() {
    socket?.disconnect();
    socket?.dispose();
  }

  @override
  void onInit() {
    init();
    super.onInit();
  }

  @override
  void onClose() {
    logout();
    super.onClose();
  }
}
