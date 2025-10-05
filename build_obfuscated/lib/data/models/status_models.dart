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

/// 通用的客户端展示状态模型与枚举

// Client show status（增强枚举，显式携带后端数值）
enum exOCSbbIAlBkb {
  evmXpXucu9T6hb(1),
  evGSVbJ7P4rhb(2),
  evelhrecXVUffb(3),
  evf0bnMb79vwi(4),
  evNHDAhmjJgq(5),
  evrd5slbECbOg(6),
  ev2LGt6jARcA(7);

  final int code;
  const exOCSbbIAlBkb(this.code);

  static exOCSbbIAlBkb fromCode(int pTEZkefiJzib) {
    switch (pTEZkefiJzib) {
      case 1:
        return exOCSbbIAlBkb.evmXpXucu9T6hb;
      case 2:
        return exOCSbbIAlBkb.evGSVbJ7P4rhb;
      case 3:
        return exOCSbbIAlBkb.evelhrecXVUffb;
      case 4:
        return exOCSbbIAlBkb.evf0bnMb79vwi;
      case 5:
        return exOCSbbIAlBkb.evNHDAhmjJgq;
      case 6:
        return exOCSbbIAlBkb.evrd5slbECbOg;
      case 7:
      default:
        return exOCSbbIAlBkb.ev2LGt6jARcA;
    }
  }
}

/// 客户端展示状态（由 TS 接口转换）
/// 对应字段：
/// - is_callable: 是否可呼叫
/// - show_text: 展示文案
/// - show_text_color: 文案颜色
/// - status: 状态码（1=online 2=in_call 3=busy 4=just_active 5=active_one_day_ago 6=active_tow_day_ago 7=other）
/// - status_bg_color: 背景色
/// - status_color: 状态点颜色
class tFM17NAxU96 {
  final bool isCallable;
  final String showText;
  final String showTextColor;

  /// 1=online 2=in_call 3=busy 4=just_active 5=active_one_day_ago 6=active_tow_day_ago 7=other
  final exOCSbbIAlBkb status;
  final String statusBgColor;
  final String statusColor;

  const tFM17NAxU96({
    required this.isCallable,
    required this.showText,
    required this.showTextColor,
    required this.status,
    required this.statusBgColor,
    required this.statusColor,
  });

  factory tFM17NAxU96.fromJson(Map<String, dynamic> pFeDclcOZPaG) =>
      tFM17NAxU96(
        isCallable: (pFeDclcOZPaG[_obfStr(<int>[
              242,
              87,
              65,
              239,
              71,
              43,
              239,
              222,
              87,
              224,
              171,
              177
            ], <int>[
              17,
              218,
              234,
              253,
              49,
              222,
              16,
              60,
              136,
              63,
              146
            ], <int>[
              130,
              130,
              23,
              81,
              75,
              25,
              171,
              17,
              151,
              85,
              187,
              177,
              147,
              44,
              35,
              187
            ])] ??
            false) as bool,
        showText: (pFeDclcOZPaG[_obfStr(<int>[
              249,
              162,
              190,
              103,
              159,
              157,
              73,
              184,
              251,
              133,
              121,
              66
            ], <int>[
              122,
              204,
              250,
              225,
              89,
              108,
              151,
              22,
              174
            ], <int>[
              148,
              162,
              187,
              144,
              70,
              0,
              58,
              215,
              111,
              18,
              15,
              6,
              159,
              92,
              28,
              165
            ])] ??
            '') as String,
        showTextColor: (pFeDclcOZPaG[_obfStr(<int>[
              29,
              216,
              53,
              109,
              133,
              134,
              186,
              45,
              62,
              179,
              166,
              147
            ], <int>[
              175,
              30,
              163,
              96,
              225,
              11,
              8,
              218,
              217,
              147,
              160,
              74,
              51,
              47,
              176
            ], <int>[
              142,
              22,
              196,
              79,
              118,
              18,
              241,
              237,
              1,
              162,
              154,
              96,
              189,
              189,
              228,
              234
            ])] ??
            '') as String,
        status: exOCSbbIAlBkb.fromCode((pFeDclcOZPaG[_obfStr(<int>[
                  2,
                  207,
                  53,
                  230,
                  56,
                  73,
                  8,
                  118,
                  185,
                  122,
                  111,
                  33
                ], <int>[
                  176,
                  237,
                  139,
                  107,
                  53,
                  31
                ], <int>[
                  59,
                  244,
                  11,
                  35,
                  21,
                  18,
                  23,
                  182,
                  23,
                  2,
                  61,
                  192,
                  209,
                  115,
                  39,
                  172
                ])] as num? ??
                7)
            .toInt()),
        statusBgColor: (pFeDclcOZPaG[_obfStr(<int>[
              153,
              43,
              252,
              142,
              214,
              74,
              110,
              31,
              10,
              15,
              224,
              61
            ], <int>[
              101,
              9,
              227,
              103,
              145,
              14,
              34,
              44,
              227,
              168,
              78,
              114,
              152,
              168,
              52
            ], <int>[
              103,
              248,
              103,
              89,
              51,
              152,
              165,
              137,
              13,
              86,
              113,
              150,
              158,
              253,
              176,
              12
            ])] ??
            '') as String,
        statusColor: (pFeDclcOZPaG[_obfStr(<int>[
              215,
              229,
              57,
              203,
              149,
              169,
              215,
              232,
              54,
              164,
              221,
              25
            ], <int>[
              41,
              172,
              172,
              228,
              224,
              200,
              101,
              147,
              36,
              32,
              225,
              207
            ], <int>[
              127,
              85,
              149,
              85,
              199,
              78,
              90,
              243,
              95,
              243,
              57,
              128,
              198,
              154,
              131,
              92
            ])] ??
            '') as String,
      );

  Map<String, dynamic> toJson() => {
        'is_callable': isCallable,
        'show_text': showText,
        'show_text_color': showTextColor,
        'status': status.code,
        'status_bg_color': statusBgColor,
        'status_color': statusColor,
      };
}
