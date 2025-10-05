import 'dart:async';

import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import 'user_service.dart';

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

class toQpaGeRyDO extends GetxService {
  static toQpaGeRyDO get to =>
      Get.isRegistered<toQpaGeRyDO>() ? Get.find() : Get.put(toQpaGeRyDO());

  IO.Socket? socket;

  String url = _obfStr(<int>[
    163,
    237,
    38,
    51,
    182,
    190,
    183,
    107,
    175,
    169,
    41,
    37
  ], <int>[
    105,
    100,
    203,
    20,
    124,
    41,
    67,
    48,
    187,
    59,
    185,
    112,
    242,
    110,
    65,
    246,
    89,
    183,
    243,
    77,
    239,
    55,
    14,
    184,
    0,
    168,
    77,
    16
  ], <int>[
    132,
    8,
    96,
    203,
    179,
    92,
    94,
    159,
    159,
    136,
    100,
    95,
    184,
    230,
    207,
    128
  ]);

  /// 连接 socket
  void _miDoHs7TXd5() {
    if (!tL4btwbgMsml.to.isLoggedIn) return;
    socket = IO.io(url, {
      'transports': [
        _obfStr(<int>[
          193,
          228,
          191,
          39,
          62,
          92,
          129,
          121,
          186,
          157,
          248,
          223
        ], <int>[
          155,
          205,
          219,
          46,
          178,
          40,
          117,
          95,
          200
        ], <int>[
          71,
          223,
          211,
          108,
          83,
          30,
          86,
          135,
          5,
          156,
          74,
          164,
          171,
          236,
          8,
          43
        ])
      ],
      'autoConnect': true,
      'reconnection': true, // 似乎内部已做重连处理
      "forceNew": true,
    });
    socket?.on(
        _obfStr(<int>[
          249,
          140,
          157,
          179,
          201,
          53,
          162,
          234,
          24,
          29,
          95,
          21
        ], <int>[
          152,
          249,
          78,
          95,
          112,
          47,
          233
        ], <int>[
          101,
          137,
          31,
          61,
          199,
          155,
          72,
          249,
          236,
          163,
          174,
          36,
          170,
          233,
          63,
          212
        ]), (pXmkzhck4EfN) {
      vv2M49bh76Ol.i(_obfStr(<int>[
        91,
        39,
        63,
        98,
        217,
        95,
        7,
        197,
        198,
        242,
        189,
        209
      ], <int>[
        11,
        113,
        103,
        28,
        218,
        242,
        71,
        30,
        129,
        86,
        42
      ], <int>[
        235,
        244,
        213,
        8,
        96,
        102,
        254,
        155,
        0,
        102,
        49,
        182,
        64,
        65,
        122,
        224
      ]));
    });
    socket?.onConnect((_pBQVVNIFRrH) {
      vv2M49bh76Ol.i(_obfStr(<int>[
        2,
        197,
        168,
        148,
        16,
        217,
        118,
        144,
        177,
        227,
        36,
        45
      ], <int>[
        121,
        83,
        210,
        228,
        82,
        164,
        233,
        2,
        28,
        167,
        73
      ], <int>[
        215,
        125,
        186,
        234,
        0,
        222,
        123,
        202,
        132,
        206,
        119,
        210,
        28,
        99,
        187,
        147
      ]));
    });
    // 事件处理
    socket?.on(
        _obfStr(<int>[
          29,
          121,
          215,
          49,
          173,
          224,
          126,
          194,
          107,
          233,
          29,
          132
        ], <int>[
          44,
          131,
          234,
          74,
          6,
          62,
          180,
          150,
          185,
          105,
          86,
          111,
          252
        ], <int>[
          68,
          75,
          86,
          211,
          39,
          133,
          56,
          129,
          67,
          4,
          249,
          167,
          137,
          10,
          204,
          40
        ]),
        (ppwsJME4KaD) {});
    socket?.on(
        _obfStr(<int>[
          242,
          177,
          253,
          83,
          150,
          46,
          54,
          84,
          228,
          223,
          82,
          235
        ], <int>[
          115,
          17,
          252,
          249,
          254,
          45,
          85,
          120,
          235,
          84,
          42,
          81
        ], <int>[
          37,
          45,
          97,
          169,
          68,
          5,
          75,
          120,
          91,
          147,
          200,
          110,
          138,
          133,
          116,
          46
        ]),
        (pEyIxvbDtH8T) {});

    socket?.onConnectError((pnplAqbwqdkI) {
      vv2M49bh76Ol.e({"socket 连接错误": pnplAqbwqdkI});
    });

    socket?.onDisconnect((_peSjVobp8YgI) {
      vv2M49bh76Ol.e(_obfStr(<int>[
        199,
        210,
        36,
        232,
        62,
        102,
        78,
        129,
        198,
        125,
        20,
        176
      ], <int>[
        253,
        91,
        159,
        213,
        158,
        170,
        5,
        214,
        70,
        182,
        102
      ], <int>[
        57,
        121,
        255,
        239,
        186,
        226,
        79,
        113,
        213,
        148,
        147,
        11,
        72,
        62,
        68,
        57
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
