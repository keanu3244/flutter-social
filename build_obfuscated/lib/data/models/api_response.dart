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

class t9XHmlyAZg4<T> {
  final int dmError;
  final String errorMsg;
  final T? data;

  t9XHmlyAZg4({required this.dmError, required this.errorMsg, this.data});

  bool get isSuccess => dmError == 0;
  bool get isError => dmError != 0;

  factory t9XHmlyAZg4.fromJson(
      Map<String, dynamic> pso6UQbu5fHY, T Function(dynamic)? ptlqmHbf6nWx) {
    return t9XHmlyAZg4<T>(
      dmError: pso6UQbu5fHY[_obfStr(<int>[
            106,
            43,
            25,
            68,
            84,
            97,
            240,
            155,
            48,
            201,
            140,
            179
          ], <int>[
            189,
            173,
            32,
            62,
            29,
            68,
            233,
            225
          ], <int>[
            161,
            91,
            110,
            179,
            7,
            196,
            43,
            243,
            206,
            55,
            196,
            61,
            117,
            203,
            184,
            34
          ])] ??
          0,
      errorMsg: pso6UQbu5fHY[_obfStr(<int>[
            150,
            233,
            151,
            101,
            149,
            136,
            245,
            31,
            231,
            72,
            90,
            128
          ], <int>[
            162,
            55,
            241,
            143,
            2,
            248,
            206,
            178,
            226
          ], <int>[
            185,
            6,
            89,
            201,
            164,
            63,
            121,
            5,
            170,
            195,
            206,
            26,
            123,
            101,
            114,
            145
          ])] ??
          '',
      data: pso6UQbu5fHY[_obfStr(<int>[
                    189,
                    53,
                    80,
                    49,
                    43,
                    28,
                    158,
                    66,
                    150,
                    16,
                    110,
                    58
                  ], <int>[
                    86,
                    120,
                    24,
                    51
                  ], <int>[
                    10,
                    204,
                    202,
                    85,
                    247,
                    243,
                    90,
                    214,
                    129,
                    71,
                    223,
                    19,
                    16,
                    26,
                    58,
                    6
                  ])] !=
                  null &&
              ptlqmHbf6nWx != null
          ? ptlqmHbf6nWx(pso6UQbu5fHY[_obfStr(<int>[
              4,
              94,
              122,
              77,
              140,
              136,
              39,
              67,
              10,
              236,
              244,
              63
            ], <int>[
              115,
              219,
              103,
              30
            ], <int>[
              52,
              37,
              145,
              159,
              217,
              166,
              223,
              170,
              196,
              171,
              65,
              23,
              101,
              157,
              82,
              239
            ])])
          : pso6UQbu5fHY[_obfStr(<int>[
              200,
              137,
              31,
              111,
              172,
              101,
              12,
              249,
              226,
              170,
              112,
              200
            ], <int>[
              183,
              82,
              6,
              91
            ], <int>[
              21,
              206,
              135,
              206,
              157,
              116,
              26,
              56,
              169,
              147,
              33,
              150,
              96,
              18,
              220,
              69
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
