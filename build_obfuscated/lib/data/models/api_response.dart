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

class t5u9ifbNbffgb<T> {
  final int dmError;
  final String errorMsg;
  final T? data;

  t5u9ifbNbffgb({required this.dmError, required this.errorMsg, this.data});

  bool get isSuccess => dmError == 0;
  bool get isError => dmError != 0;

  factory t5u9ifbNbffgb.fromJson(
      Map<String, dynamic> pVxKq8bl9Lvm, T Function(dynamic)? pYDmLucWW5t3) {
    return t5u9ifbNbffgb<T>(
      dmError: pVxKq8bl9Lvm[_obfStr(<int>[
            24,
            65,
            141,
            110,
            0,
            225,
            158,
            32,
            94,
            163,
            138,
            87
          ], <int>[
            46,
            253,
            173,
            164,
            34,
            29,
            247,
            156
          ], <int>[
            36,
            217,
            65,
            157,
            11,
            150,
            203,
            111,
            107,
            139,
            109,
            139,
            40,
            70,
            200,
            140
          ])] ??
          0,
      errorMsg: pVxKq8bl9Lvm[_obfStr(<int>[
            213,
            109,
            38,
            198,
            121,
            136,
            80,
            64,
            0,
            124,
            95,
            72
          ], <int>[
            185,
            161,
            167,
            198,
            147,
            253,
            162,
            153,
            24
          ], <int>[
            98,
            175,
            82,
            69,
            218,
            131,
            239,
            112,
            29,
            159,
            61,
            74,
            197,
            4,
            167,
            209
          ])] ??
          '',
      data: pVxKq8bl9Lvm[_obfStr(<int>[
                    130,
                    113,
                    46,
                    69,
                    68,
                    154,
                    164,
                    17,
                    30,
                    169,
                    247,
                    101
                  ], <int>[
                    34,
                    57,
                    213,
                    196
                  ], <int>[
                    12,
                    6,
                    83,
                    87,
                    195,
                    129,
                    162,
                    231,
                    10,
                    158,
                    100,
                    106,
                    104,
                    51,
                    74,
                    82
                  ])] !=
                  null &&
              pYDmLucWW5t3 != null
          ? pYDmLucWW5t3(pVxKq8bl9Lvm[_obfStr(<int>[
              70,
              106,
              149,
              210,
              247,
              237,
              23,
              141,
              2,
              101,
              15,
              189
            ], <int>[
              35,
              207,
              74,
              63
            ], <int>[
              197,
              162,
              46,
              2,
              21,
              110,
              1,
              61,
              57,
              184,
              26,
              193,
              6,
              10,
              89,
              46
            ])])
          : pVxKq8bl9Lvm[_obfStr(<int>[
              250,
              146,
              52,
              9,
              41,
              32,
              151,
              3,
              45,
              162,
              114,
              136
            ], <int>[
              70,
              41,
              100,
              238
            ], <int>[
              182,
              24,
              244,
              55,
              65,
              80,
              171,
              105,
              26,
              90,
              71,
              15,
              82,
              110,
              214,
              62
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
