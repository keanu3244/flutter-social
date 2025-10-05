import 'dart:async';

import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/logger/app_logger.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import 'user_service.dart';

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

class tLnowgbT2xDcb extends GetxService {
  static tLnowgbT2xDcb get to =>
      Get.isRegistered<tLnowgbT2xDcb>() ? Get.find() : Get.put(tLnowgbT2xDcb());

  IO.Socket? socket;

  String url = _obfStr(<int>[
    32,
    139,
    50,
    134,
    24,
    222,
    175,
    152,
    127,
    199,
    127,
    97
  ], <int>[
    137,
    224,
    70,
    121,
    141,
    65,
    254,
    185,
    89,
    130,
    39,
    215,
    213,
    12,
    154,
    214,
    27,
    234,
    13,
    91,
    171,
    106,
    22,
    212,
    103,
    159,
    65,
    12
  ], <int>[
    43,
    84,
    110,
    115,
    25,
    198,
    24,
    135,
    228,
    109,
    164,
    80,
    159,
    215,
    161,
    201
  ]);

  /// 连接 socket
  void _mqmV5jIJQIgb() {
    if (!tbut8icXHKmL.to.isLoggedIn) return;
    socket = IO.io(url, {
      'transports': [
        _obfStr(<int>[
          207,
          73,
          177,
          137,
          80,
          67,
          143,
          20,
          233,
          165,
          151,
          103
        ], <int>[
          151,
          231,
          39,
          21,
          169,
          234,
          148,
          198,
          40
        ], <int>[
          215,
          81,
          9,
          182,
          39,
          172,
          250,
          215,
          71,
          185,
          68,
          104,
          10,
          243,
          189,
          154
        ])
      ],
      'autoConnect': true,
      'reconnection': true, // 似乎内部已做重连处理
      "forceNew": true,
    });
    socket?.on(
        _obfStr(<int>[
          229,
          210,
          51,
          187,
          9,
          36,
          207,
          62,
          157,
          243,
          207,
          251
        ], <int>[
          108,
          80,
          97,
          84,
          43,
          42,
          180
        ], <int>[
          22,
          71,
          56,
          249,
          26,
          23,
          151,
          232,
          55,
          22,
          43,
          59,
          98,
          225,
          199,
          241
        ]), (pasTmLbxIYF6) {
      vnjXehcyxKuH.i(_obfStr(<int>[
        223,
        50,
        18,
        108,
        20,
        33,
        232,
        11,
        142,
        190,
        50,
        70
      ], <int>[
        155,
        252,
        209,
        197,
        12,
        242,
        111,
        214,
        130,
        35,
        242
      ], <int>[
        16,
        251,
        118,
        109,
        212,
        171,
        255,
        108,
        203,
        200,
        224,
        217,
        70,
        91,
        139,
        22
      ]));
    });
    socket?.onConnect((_pGs6lLciAWF) {
      vnjXehcyxKuH.i(_obfStr(<int>[
        126,
        188,
        183,
        110,
        107,
        240,
        27,
        212,
        67,
        59,
        6,
        4
      ], <int>[
        181,
        188,
        36,
        189,
        140,
        254,
        0,
        217,
        103,
        160,
        146
      ], <int>[
        129,
        190,
        37,
        75,
        132,
        212,
        165,
        66,
        106,
        2,
        67,
        27,
        28,
        77,
        38,
        172
      ]));
    });
    // 事件处理
    socket?.on(
        _obfStr(<int>[
          5,
          248,
          17,
          135,
          213,
          46,
          169,
          185,
          240,
          109,
          138,
          169
        ], <int>[
          0,
          36,
          176,
          109,
          0,
          166,
          253,
          106,
          81,
          32,
          147,
          85,
          150
        ], <int>[
          127,
          143,
          41,
          78,
          200,
          35,
          251,
          147,
          231,
          223,
          160,
          42,
          246,
          199,
          75,
          137
        ]),
        (pj6MbdbKeB5p) {});
    socket?.on(
        _obfStr(<int>[
          2,
          114,
          94,
          188,
          22,
          220,
          213,
          43,
          185,
          157,
          113,
          204
        ], <int>[
          241,
          159,
          149,
          183,
          232,
          88,
          146,
          207,
          77,
          94,
          121,
          89
        ], <int>[
          211,
          208,
          83,
          166,
          68,
          60,
          155,
          238,
          107,
          164,
          253,
          153,
          8,
          85,
          45,
          245
        ]),
        (paPUY2bs8xID) {});

    socket?.onConnectError((pfGuStcFmUuN) {
      vnjXehcyxKuH.e({"socket 连接错误": pfGuStcFmUuN});
    });

    socket?.onDisconnect((_pXmO5tcIwpU8) {
      vnjXehcyxKuH.e(_obfStr(<int>[
        177,
        207,
        22,
        210,
        151,
        69,
        1,
        222,
        23,
        237,
        198,
        11
      ], <int>[
        56,
        168,
        248,
        93,
        38,
        160,
        243,
        128,
        44,
        127,
        230
      ], <int>[
        178,
        67,
        54,
        4,
        112,
        131,
        56,
        19,
        253,
        40,
        117,
        109,
        183,
        180,
        104,
        140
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
