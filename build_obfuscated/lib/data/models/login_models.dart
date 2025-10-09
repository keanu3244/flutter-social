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

class tQJykMbXqAKZ {
  final String deviceId;

  tQJykMbXqAKZ({required this.deviceId});

  Map<String, dynamic> toJson() {
    return {'device_id': deviceId};
  }
}

class tiYaYjMzjQ {
  final int uid;
  final String session;
  final bool firstLogin;

  tiYaYjMzjQ(
      {required this.uid, required this.session, required this.firstLogin});

  factory tiYaYjMzjQ.fromJson(Map<String, dynamic> pagrRgbbb371) {
    return tiYaYjMzjQ(
      uid: pagrRgbbb371[_obfStr(<int>[
        178,
        63,
        237,
        210,
        103,
        107,
        83,
        174,
        135,
        58,
        126,
        179
      ], <int>[
        252,
        14,
        198
      ], <int>[
        49,
        9,
        128,
        36,
        146,
        227,
        187,
        241,
        19,
        151,
        72,
        4,
        255,
        108,
        78,
        52
      ])] as int,
      session: pagrRgbbb371[_obfStr(<int>[
        95,
        153,
        11,
        227,
        141,
        45,
        222,
        229,
        200,
        127,
        89,
        128
      ], <int>[
        53,
        83,
        167,
        254,
        120,
        52,
        79
      ], <int>[
        48,
        142,
        36,
        48,
        142,
        28,
        77,
        159,
        191,
        61,
        240,
        61,
        22,
        58,
        229,
        145
      ])] as String,
      firstLogin: pagrRgbbb371[_obfStr(<int>[
        206,
        77,
        22,
        25,
        8,
        68,
        154,
        18,
        153,
        207,
        146,
        22
      ], <int>[
        114,
        25,
        96,
        201,
        113,
        255,
        117,
        199,
        117,
        86,
        61
      ], <int>[
        224,
        189,
        19,
        33,
        66,
        191,
        237,
        130,
        16,
        48,
        202,
        40,
        147,
        155,
        74,
        253
      ])] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {'uid': uid, 'session': session, 'first_login': firstLogin};
  }
}

// 移除本地 UserInfo，占用名改由 user_models.dart 提供更完整的用户资料模型。
