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

class t6ws7XpPVdy<T> {
  final int dmError;
  final String errorMsg;
  final T? data;

  t6ws7XpPVdy({required this.dmError, required this.errorMsg, this.data});

  bool get isSuccess => dmError == 0;
  bool get isError => dmError != 0;

  factory t6ws7XpPVdy.fromJson(
      Map<String, dynamic> plEYC1bTha1J, T Function(dynamic)? p06j3kb268ZN) {
    return t6ws7XpPVdy<T>(
      dmError: plEYC1bTha1J[_obfStr(<int>[
            16,
            168,
            12,
            163,
            43,
            191,
            222,
            69,
            106,
            155,
            91,
            21
          ], <int>[
            98,
            45,
            143,
            240,
            92,
            181,
            83,
            61
          ], <int>[
            201,
            0,
            230,
            208,
            160,
            18,
            56,
            51,
            157,
            42,
            183,
            249,
            251,
            41,
            132,
            226
          ])] ??
          0,
      errorMsg: plEYC1bTha1J[_obfStr(<int>[
            180,
            229,
            213,
            11,
            26,
            159,
            186,
            73,
            47,
            168,
            52,
            172
          ], <int>[
            55,
            245,
            44,
            41,
            28,
            164,
            216,
            239,
            76
          ], <int>[
            146,
            200,
            221,
            80,
            222,
            248,
            55,
            221,
            80,
            211,
            35,
            107,
            14,
            206,
            211,
            175
          ])] ??
          '',
      data: plEYC1bTha1J[_obfStr(<int>[
                    130,
                    220,
                    25,
                    144,
                    26,
                    188,
                    66,
                    172,
                    74,
                    175,
                    48,
                    154
                  ], <int>[
                    144,
                    69,
                    35,
                    135
                  ], <int>[
                    31,
                    231,
                    40,
                    7,
                    205,
                    154,
                    210,
                    103,
                    170,
                    191,
                    203,
                    105,
                    20,
                    234,
                    166,
                    250
                  ])] !=
                  null &&
              p06j3kb268ZN != null
          ? p06j3kb268ZN(plEYC1bTha1J[_obfStr(<int>[
              211,
              26,
              86,
              52,
              232,
              30,
              244,
              146,
              32,
              179,
              178,
              111
            ], <int>[
              150,
              164,
              106,
              246
            ], <int>[
              203,
              146,
              43,
              211,
              159,
              199,
              196,
              2,
              1,
              255,
              233,
              70,
              9,
              147,
              79,
              44
            ])])
          : plEYC1bTha1J[_obfStr(<int>[
              194,
              141,
              78,
              174,
              134,
              54,
              30,
              21,
              121,
              81,
              26,
              63
            ], <int>[
              153,
              67,
              123,
              4
            ], <int>[
              164,
              160,
              33,
              177,
              157,
              223,
              73,
              45,
              19,
              124,
              45,
              83,
              155,
              99,
              148,
              129
            ])] as T?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'dm_error': dmError, 'error_msg': errorMsg, 'data': data};
  }

  @override
  String toString() {
    return 'ApiResponse{dmError: $dmError, errorMsg: $errorMsg, data: $data}';
  }
}
