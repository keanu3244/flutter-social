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

class tadK8nl0ykk<T> {
  final int dmError;
  final String errorMsg;
  final T? data;

  tadK8nl0ykk({required this.dmError, required this.errorMsg, this.data});

  bool get isSuccess => dmError == 0;
  bool get isError => dmError != 0;

  factory tadK8nl0ykk.fromJson(
      Map<String, dynamic> pBgjDjcBzxdhb, T Function(dynamic)? pfAJfQbk8eeeb) {
    return tadK8nl0ykk<T>(
      dmError: pBgjDjcBzxdhb[_obfStr(<int>[
            241,
            140,
            231,
            100,
            154,
            248,
            81,
            253,
            222,
            34,
            202,
            172
          ], <int>[
            206,
            193,
            29,
            85,
            91,
            107,
            15,
            157
          ], <int>[
            19,
            32,
            44,
            124,
            198,
            229,
            23,
            223,
            236,
            179,
            197,
            63,
            251,
            161,
            92,
            160
          ])] ??
          0,
      errorMsg: pBgjDjcBzxdhb[_obfStr(<int>[
            166,
            255,
            1,
            49,
            5,
            94,
            102,
            193,
            115,
            56,
            11,
            237
          ], <int>[
            126,
            171,
            139,
            9,
            222,
            172,
            194,
            84,
            100
          ], <int>[
            45,
            96,
            47,
            29,
            41,
            32,
            100,
            88,
            131,
            131,
            245,
            45,
            71,
            198,
            73,
            122
          ])] ??
          '',
      data: pBgjDjcBzxdhb[_obfStr(<int>[
                    76,
                    77,
                    84,
                    167,
                    216,
                    110,
                    91,
                    46,
                    105,
                    158,
                    219,
                    98
                  ], <int>[
                    25,
                    185,
                    96,
                    152
                  ], <int>[
                    167,
                    194,
                    63,
                    144,
                    90,
                    0,
                    241,
                    176,
                    61,
                    89,
                    130,
                    223,
                    73,
                    103,
                    140,
                    200
                  ])] !=
                  null &&
              pfAJfQbk8eeeb != null
          ? pfAJfQbk8eeeb(pBgjDjcBzxdhb[_obfStr(<int>[
              80,
              196,
              190,
              172,
              120,
              173,
              5,
              229,
              223,
              63,
              4,
              219
            ], <int>[
              97,
              1,
              164,
              162
            ], <int>[
              161,
              2,
              85,
              155,
              86,
              174,
              231,
              211,
              153,
              198,
              141,
              178,
              23,
              127,
              145,
              62
            ])])
          : pBgjDjcBzxdhb[_obfStr(<int>[
              41,
              75,
              89,
              110,
              110,
              115,
              40,
              27,
              96,
              245,
              233,
              7
            ], <int>[
              172,
              12,
              251,
              66
            ], <int>[
              22,
              171,
              217,
              177,
              195,
              110,
              155,
              26,
              29,
              55,
              12,
              222,
              67,
              231,
              16,
              104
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
