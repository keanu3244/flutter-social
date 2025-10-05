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

class t77jR6bODaDX {
  final String deviceId;

  t77jR6bODaDX({required this.deviceId});

  Map<String, dynamic> toJson() {
    return {'device_id': deviceId};
  }
}

class tNTeON4cU1eb {
  final int uid;
  final String session;
  final bool firstLogin;

  tNTeON4cU1eb(
      {required this.uid, required this.session, required this.firstLogin});

  factory tNTeON4cU1eb.fromJson(Map<String, dynamic> pXOHwvZ7XlL) {
    return tNTeON4cU1eb(
      uid: pXOHwvZ7XlL[_obfStr(<int>[
        174,
        67,
        44,
        45,
        116,
        176,
        162,
        71,
        190,
        76,
        158,
        253
      ], <int>[
        42,
        171,
        198
      ], <int>[
        221,
        99,
        144,
        236,
        4,
        211,
        189,
        247,
        253,
        19,
        80,
        216,
        123,
        15,
        43,
        81
      ])] as int,
      session: pXOHwvZ7XlL[_obfStr(<int>[
        99,
        216,
        195,
        211,
        33,
        196,
        229,
        233,
        89,
        27,
        178,
        140
      ], <int>[
        252,
        216,
        130,
        74,
        35,
        193,
        238
      ], <int>[
        183,
        163,
        169,
        168,
        75,
        195,
        231,
        217,
        101,
        56,
        129,
        244,
        115,
        86,
        66,
        86
      ])] as String,
      firstLogin: pXOHwvZ7XlL[_obfStr(<int>[
        203,
        131,
        162,
        135,
        55,
        163,
        208,
        48,
        52,
        163,
        130,
        182
      ], <int>[
        64,
        52,
        3,
        91,
        234,
        199,
        185,
        93,
        38,
        130,
        45
      ], <int>[
        225,
        62,
        196,
        21,
        222,
        183,
        177,
        92,
        195,
        202,
        23,
        116,
        102,
        197,
        11,
        121
      ])] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {'uid': uid, 'session': session, 'first_login': firstLogin};
  }
}

// 移除本地 UserInfo，占用名改由 user_models.dart 提供更完整的用户资料模型。
