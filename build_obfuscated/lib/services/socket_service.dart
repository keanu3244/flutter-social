import 'dart:async';

import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import 'user_service.dart';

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

class tl27mhbGKX29 extends GetxService {
  static tl27mhbGKX29 get to =>
      Get.isRegistered<tl27mhbGKX29>() ? Get.find() : Get.put(tl27mhbGKX29());

  IO.Socket? socket;

  String url = _obfStr(<int>[
    189,
    99,
    236,
    12,
    98,
    124,
    215,
    13,
    234,
    58,
    236,
    222
  ], <int>[
    34,
    78,
    85,
    133,
    156,
    12,
    242,
    52,
    214,
    8,
    219,
    170,
    107,
    145,
    255,
    19,
    231,
    159,
    17,
    220,
    148,
    191,
    196,
    145,
    86,
    33,
    201,
    214
  ], <int>[
    187,
    137,
    42,
    76,
    171,
    97,
    42,
    147,
    146,
    171,
    173,
    54,
    114,
    73,
    157,
    223
  ]);

  /// 连接 socket
  void _mccPkI5fnNjb() {
    if (!tGzFj3bvSc8k.to.isLoggedIn) return;
    socket = IO.io(url, {
      'transports': [
        _obfStr(<int>[
          117,
          119,
          255,
          73,
          60,
          59,
          29,
          211,
          127,
          43,
          208,
          1
        ], <int>[
          94,
          127,
          193,
          1,
          209,
          229,
          8,
          228,
          8
        ], <int>[
          60,
          92,
          50,
          131,
          250,
          116,
          78,
          97,
          201,
          238,
          3,
          225,
          134,
          18,
          236,
          190
        ])
      ],
      'autoConnect': true,
      'reconnection': true, // 似乎内部已做重连处理
      "forceNew": true,
    });
    socket?.on(
        _obfStr(<int>[
          143,
          160,
          229,
          165,
          235,
          180,
          61,
          163,
          16,
          182,
          56,
          232
        ], <int>[
          28,
          11,
          7,
          111,
          128,
          90,
          86
        ], <int>[
          122,
          167,
          71,
          74,
          134,
          45,
          143,
          188,
          179,
          200,
          6,
          66,
          206,
          187,
          174,
          191
        ]), (pJM5ovbW9gkw) {
      vSHuVqccsSzm.i(_obfStr(<int>[
        46,
        248,
        247,
        41,
        4,
        105,
        152,
        45,
        23,
        64,
        52,
        150
      ], <int>[
        237,
        184,
        252,
        216,
        57,
        138,
        254,
        134,
        40,
        169,
        141
      ], <int>[
        164,
        6,
        2,
        8,
        201,
        99,
        97,
        220,
        51,
        109,
        69,
        14,
        240,
        35,
        45,
        169
      ]));
    });
    socket?.onConnect((_plPlnAVomqib) {
      vSHuVqccsSzm.i(_obfStr(<int>[
        250,
        176,
        110,
        52,
        144,
        167,
        72,
        44,
        143,
        215,
        183,
        190
      ], <int>[
        203,
        223,
        124,
        2,
        96,
        189,
        226,
        231,
        67,
        157,
        94
      ], <int>[
        150,
        128,
        64,
        198,
        39,
        175,
        10,
        179,
        114,
        249,
        166,
        121,
        191,
        254,
        36,
        184
      ]));
    });
    // 事件处理
    socket?.on(
        _obfStr(<int>[
          141,
          176,
          185,
          70,
          40,
          151,
          203,
          29,
          79,
          6,
          181,
          154
        ], <int>[
          207,
          51,
          231,
          148,
          46,
          109,
          69,
          187,
          52,
          72,
          27,
          45,
          51
        ], <int>[
          216,
          216,
          246,
          5,
          187,
          90,
          16,
          125,
          121,
          130,
          163,
          91,
          198,
          141,
          155,
          228
        ]),
        (pUlefLMowpn) {});
    socket?.on(
        _obfStr(<int>[
          145,
          188,
          195,
          127,
          131,
          210,
          216,
          117,
          239,
          212,
          215,
          111
        ], <int>[
          235,
          98,
          155,
          165,
          71,
          204,
          84,
          148,
          160,
          52,
          205,
          218
        ], <int>[
          203,
          171,
          4,
          209,
          67,
          63,
          205,
          124,
          184,
          216,
          217,
          128,
          174,
          154,
          133,
          84
        ]),
        (p6pKNzbuUWrv) {});

    socket?.onConnectError((pw4uzPbP4XeV) {
      vSHuVqccsSzm.e({"socket 连接错误": pw4uzPbP4XeV});
    });

    socket?.onDisconnect((_p7XXYucIB1m5) {
      vSHuVqccsSzm.e(_obfStr(<int>[
        9,
        74,
        241,
        150,
        37,
        73,
        226,
        54,
        254,
        205,
        36,
        175
      ], <int>[
        169,
        202,
        210,
        96,
        162,
        48,
        233,
        202,
        22,
        244,
        206
      ], <int>[
        253,
        218,
        255,
        146,
        153,
        245,
        68,
        88,
        177,
        254,
        6,
        167,
        11,
        119,
        92,
        70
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
