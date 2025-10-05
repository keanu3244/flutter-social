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

class t5IPMVb7e3p3 {
  final String deviceId;

  t5IPMVb7e3p3({required this.deviceId});

  Map<String, dynamic> toJson() {
    return {'device_id': deviceId};
  }
}

class tqIC4NeCyrB {
  final int uid;
  final String session;
  final bool firstLogin;

  tqIC4NeCyrB(
      {required this.uid, required this.session, required this.firstLogin});

  factory tqIC4NeCyrB.fromJson(Map<String, dynamic> pBbEIdby8hVhb) {
    return tqIC4NeCyrB(
      uid: pBbEIdby8hVhb[_obfStr(<int>[
        26,
        214,
        65,
        54,
        251,
        151,
        4,
        53,
        210,
        173,
        206,
        245
      ], <int>[
        109,
        49,
        198
      ], <int>[
        16,
        116,
        97,
        187,
        110,
        174,
        174,
        168,
        193,
        122,
        79,
        59,
        112,
        166,
        70,
        51
      ])] as int,
      session: pBbEIdby8hVhb[_obfStr(<int>[
        0,
        253,
        44,
        118,
        11,
        2,
        183,
        34,
        5,
        235,
        187,
        136
      ], <int>[
        203,
        161,
        168,
        95,
        201,
        109,
        25
      ], <int>[
        144,
        98,
        166,
        6,
        215,
        0,
        213,
        30,
        58,
        173,
        7,
        61,
        213,
        125,
        150,
        196
      ])] as String,
      firstLogin: pBbEIdby8hVhb[_obfStr(<int>[
        178,
        246,
        205,
        98,
        80,
        193,
        73,
        242,
        108,
        240,
        59,
        98
      ], <int>[
        100,
        238,
        46,
        143,
        174,
        42,
        88,
        203,
        70,
        211,
        61
      ], <int>[
        101,
        200,
        134,
        15,
        229,
        101,
        222,
        134,
        63,
        97,
        224,
        9,
        196,
        128,
        235,
        90
      ])] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {'uid': uid, 'session': session, 'first_login': firstLogin};
  }
}

// 移除本地 UserInfo，占用名改由 user_models.dart 提供更完整的用户资料模型。
