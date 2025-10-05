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

class tUfxKNbWeoHr {
  final String deviceId;

  tUfxKNbWeoHr({required this.deviceId});

  Map<String, dynamic> toJson() {
    return {'device_id': deviceId};
  }
}

class trxgHqCvV5D {
  final int uid;
  final String session;
  final bool firstLogin;

  trxgHqCvV5D(
      {required this.uid, required this.session, required this.firstLogin});

  factory trxgHqCvV5D.fromJson(Map<String, dynamic> pwxUcP02eGv) {
    return trxgHqCvV5D(
      uid: pwxUcP02eGv[_obfStr(<int>[
        83,
        251,
        242,
        171,
        145,
        60,
        125,
        21,
        160,
        252,
        193,
        7
      ], <int>[
        107,
        75,
        198
      ], <int>[
        19,
        231,
        80,
        229,
        111,
        219,
        199,
        151,
        165,
        220,
        132,
        40,
        80,
        60,
        195,
        83
      ])] as int,
      session: pwxUcP02eGv[_obfStr(<int>[
        250,
        32,
        149,
        4,
        27,
        44,
        59,
        1,
        58,
        118,
        238,
        175
      ], <int>[
        208,
        80,
        35,
        36,
        58,
        126,
        220
      ], <int>[
        132,
        246,
        195,
        247,
        213,
        130,
        74,
        38,
        210,
        41,
        238,
        46,
        9,
        33,
        220,
        53
      ])] as String,
      firstLogin: pwxUcP02eGv[_obfStr(<int>[
        109,
        113,
        93,
        128,
        103,
        205,
        79,
        114,
        142,
        12,
        54,
        9
      ], <int>[
        171,
        105,
        210,
        69,
        151,
        60,
        156,
        104,
        54,
        249,
        56
      ], <int>[
        134,
        248,
        1,
        32,
        169,
        155,
        244,
        125,
        9,
        248,
        87,
        208,
        109,
        198,
        219,
        238
      ])] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {'uid': uid, 'session': session, 'first_login': firstLogin};
  }
}

// 移除本地 UserInfo，占用名改由 user_models.dart 提供更完整的用户资料模型。
