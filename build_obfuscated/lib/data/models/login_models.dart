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

class tWOcCccO5ru1 {
  final String deviceId;

  tWOcCccO5ru1({required this.deviceId});

  Map<String, dynamic> toJson() {
    return {'device_id': deviceId};
  }
}

class tL7SrfYOoQB {
  final int uid;
  final String session;
  final bool firstLogin;

  tL7SrfYOoQB(
      {required this.uid, required this.session, required this.firstLogin});

  factory tL7SrfYOoQB.fromJson(Map<String, dynamic> puMezHsqh5e) {
    return tL7SrfYOoQB(
      uid: puMezHsqh5e[_obfStr(<int>[
        93,
        52,
        182,
        62,
        183,
        69,
        238,
        124,
        178,
        77,
        61,
        162
      ], <int>[
        103,
        180,
        86
      ], <int>[
        157,
        79,
        15,
        156,
        208,
        245,
        184,
        140,
        121,
        38,
        156,
        218,
        120,
        54,
        156,
        72
      ])] as int,
      session: puMezHsqh5e[_obfStr(<int>[
        21,
        86,
        119,
        9,
        92,
        37,
        123,
        171,
        148,
        127,
        177,
        141
      ], <int>[
        91,
        89,
        220,
        218,
        68,
        1,
        181
      ], <int>[
        206,
        188,
        54,
        43,
        249,
        214,
        191,
        160,
        41,
        105,
        10,
        219,
        132,
        224,
        197,
        206
      ])] as String,
      firstLogin: puMezHsqh5e[_obfStr(<int>[
        58,
        29,
        119,
        210,
        116,
        225,
        241,
        81,
        213,
        156,
        178,
        232
      ], <int>[
        242,
        181,
        197,
        193,
        72,
        155,
        109,
        250,
        16,
        47,
        155
      ], <int>[
        163,
        183,
        111,
        184,
        183,
        208,
        138,
        55,
        251,
        76,
        107,
        154,
        173,
        67,
        191,
        37
      ])] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {'uid': uid, 'session': session, 'first_login': firstLogin};
  }
}

// 移除本地 UserInfo，占用名改由 user_models.dart 提供更完整的用户资料模型。
