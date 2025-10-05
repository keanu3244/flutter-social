import 'dart:async';

import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import 'user_service.dart';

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

class tI3LBHg5bbi extends GetxService {
  static tI3LBHg5bbi get to =>
      Get.isRegistered<tI3LBHg5bbi>() ? Get.find() : Get.put(tI3LBHg5bbi());

  IO.Socket? socket;

  String url = _obfStr(<int>[
    219,
    228,
    73,
    214,
    118,
    235,
    79,
    223,
    166,
    164,
    144,
    61
  ], <int>[
    173,
    45,
    191,
    105,
    183,
    170,
    60,
    236,
    197,
    179,
    68,
    182,
    125,
    154,
    213,
    19,
    164,
    26,
    83,
    143,
    46,
    122,
    180,
    169,
    141,
    103,
    128,
    247
  ], <int>[
    32,
    1,
    245,
    20,
    46,
    125,
    199,
    53,
    51,
    198,
    24,
    127,
    98,
    202,
    204,
    155
  ]);

  /// 连接 socket
  void _mFpm9DYtlmK() {
    if (!tBx8KGbOZXjG.to.isLoggedIn) return;
    socket = IO.io(url, {
      'transports': [
        _obfStr(<int>[
          119,
          235,
          200,
          182,
          106,
          35,
          139,
          111,
          247,
          239,
          198,
          247
        ], <int>[
          106,
          136,
          120,
          73,
          222,
          53,
          54,
          156,
          60
        ], <int>[
          62,
          28,
          208,
          66,
          35,
          32,
          88,
          140,
          58,
          164,
          220,
          52,
          125,
          240,
          161,
          214
        ])
      ],
      'autoConnect': true,
      'reconnection': true, // 似乎内部已做重连处理
      "forceNew": true,
    });
    socket?.on(
        _obfStr(<int>[
          28,
          35,
          235,
          247,
          127,
          44,
          0,
          138,
          228,
          166,
          58,
          44
        ], <int>[
          249,
          162,
          139,
          192,
          108,
          150,
          23
        ], <int>[
          14,
          197,
          153,
          154,
          223,
          28,
          4,
          196,
          36,
          247,
          141,
          135,
          135,
          109,
          178,
          53
        ]), (p8bU0rcW8rC) {
      vqdF1kc30Sokb.i(_obfStr(<int>[
        69,
        109,
        176,
        166,
        86,
        230,
        247,
        7,
        66,
        131,
        208,
        143
      ], <int>[
        104,
        89,
        96,
        162,
        19,
        122,
        61,
        38,
        185,
        205,
        200
      ], <int>[
        63,
        225,
        31,
        151,
        190,
        13,
        62,
        209,
        23,
        10,
        7,
        194,
        183,
        73,
        147,
        161
      ]));
    });
    socket?.onConnect((_peRvbdbPoT8t) {
      vqdF1kc30Sokb.i(_obfStr(<int>[
        117,
        17,
        155,
        145,
        61,
        79,
        3,
        222,
        190,
        137,
        220,
        39
      ], <int>[
        35,
        91,
        37,
        247,
        154,
        75,
        231,
        243,
        35,
        96,
        76
      ], <int>[
        222,
        167,
        125,
        40,
        247,
        17,
        114,
        23,
        205,
        225,
        152,
        94,
        155,
        84,
        162,
        126
      ]));
    });
    // 事件处理
    socket?.on(
        _obfStr(<int>[
          74,
          123,
          75,
          146,
          85,
          255,
          219,
          50,
          104,
          115,
          120,
          170
        ], <int>[
          87,
          140,
          44,
          178,
          244,
          219,
          68,
          2,
          184,
          43,
          145,
          150,
          112
        ], <int>[
          210,
          232,
          118,
          194,
          132,
          70,
          193,
          152,
          158,
          125,
          196,
          28,
          80,
          222,
          34,
          241
        ]),
        (pGmABCvHa6I) {});
    socket?.on(
        _obfStr(<int>[
          15,
          139,
          209,
          182,
          21,
          166,
          9,
          245,
          28,
          210,
          226,
          120
        ], <int>[
          167,
          147,
          63,
          164,
          214,
          125,
          4,
          62,
          36,
          146,
          214,
          66
        ], <int>[
          43,
          98,
          218,
          105,
          139,
          27,
          216,
          134,
          72,
          29,
          2,
          59,
          165,
          61,
          209,
          232
        ]),
        (pt89Z7bbqzVhb) {});

    socket?.onConnectError((p9tc6bcO4dk) {
      vqdF1kc30Sokb.e({"socket 连接错误": p9tc6bcO4dk});
    });

    socket?.onDisconnect((_pYN7eFbNJzFJ) {
      vqdF1kc30Sokb.e(_obfStr(<int>[
        68,
        112,
        108,
        242,
        126,
        157,
        234,
        211,
        122,
        192,
        85,
        69
      ], <int>[
        212,
        30,
        94,
        79,
        117,
        11,
        191,
        82,
        245,
        191,
        11
      ], <int>[
        12,
        251,
        127,
        228,
        27,
        234,
        103,
        109,
        98,
        245,
        227,
        137,
        243,
        141,
        61,
        97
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
