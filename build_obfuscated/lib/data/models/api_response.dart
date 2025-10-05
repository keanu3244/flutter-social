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

class tiq9tmNtBeg<T> {
  final int dmError;
  final String errorMsg;
  final T? data;

  tiq9tmNtBeg({required this.dmError, required this.errorMsg, this.data});

  bool get isSuccess => dmError == 0;
  bool get isError => dmError != 0;

  factory tiq9tmNtBeg.fromJson(
      Map<String, dynamic> p6ztLqbYJieI, T Function(dynamic)? ppY7wFbDiL9d) {
    return tiq9tmNtBeg<T>(
      dmError: p6ztLqbYJieI[_obfStr(<int>[
            125,
            228,
            232,
            75,
            177,
            226,
            198,
            91,
            4,
            31,
            174,
            79
          ], <int>[
            100,
            90,
            164,
            35,
            243,
            231,
            127,
            177
          ], <int>[
            106,
            189,
            174,
            224,
            177,
            247,
            70,
            207,
            178,
            176,
            144,
            207,
            144,
            190,
            102,
            78
          ])] ??
          0,
      errorMsg: p6ztLqbYJieI[_obfStr(<int>[
            97,
            175,
            172,
            33,
            56,
            233,
            121,
            77,
            207,
            207,
            69,
            71
          ], <int>[
            8,
            26,
            215,
            218,
            20,
            244,
            46,
            240,
            15
          ], <int>[
            190,
            90,
            4,
            243,
            89,
            228,
            76,
            233,
            217,
            136,
            28,
            26,
            223,
            115,
            14,
            237
          ])] ??
          '',
      data: p6ztLqbYJieI[_obfStr(<int>[
                    126,
                    65,
                    39,
                    79,
                    17,
                    5,
                    210,
                    19,
                    48,
                    181,
                    71,
                    96
                  ], <int>[
                    69,
                    222,
                    144,
                    132
                  ], <int>[
                    38,
                    33,
                    56,
                    11,
                    210,
                    181,
                    68,
                    100,
                    120,
                    253,
                    140,
                    24,
                    240,
                    26,
                    1,
                    81
                  ])] !=
                  null &&
              ppY7wFbDiL9d != null
          ? ppY7wFbDiL9d(p6ztLqbYJieI[_obfStr(<int>[
              79,
              252,
              103,
              75,
              37,
              211,
              248,
              151,
              155,
              17,
              112,
              60
            ], <int>[
              63,
              210,
              26,
              211
            ], <int>[
              147,
              214,
              99,
              164,
              236,
              70,
              15,
              184,
              56,
              0,
              6,
              219,
              104,
              177,
              35,
              252
            ])])
          : p6ztLqbYJieI[_obfStr(<int>[
              217,
              241,
              131,
              47,
              83,
              5,
              6,
              98,
              181,
              117,
              185,
              67
            ], <int>[
              105,
              54,
              135,
              97
            ], <int>[
              238,
              227,
              161,
              142,
              22,
              133,
              26,
              134,
              202,
              155,
              152,
              214,
              97,
              30,
              127,
              237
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
