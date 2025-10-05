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

/// 通用的客户端展示状态模型与枚举

// Client show status（增强枚举，显式携带后端数值）
enum eUUm4v9pNxp {
  evFylB5bmBNaI(1),
  evdSxjbbDGT3o(2),
  evWnj6Mbmo7fJ(3),
  ev24twhcEZRoT(4),
  evEM5iYtRFgp(5),
  ev9V5FGb1KlZg(6),
  evgmmeTLakF6(7);

  final int code;
  const eUUm4v9pNxp(this.code);

  static eUUm4v9pNxp fromCode(int p3JTEEDLdas) {
    switch (p3JTEEDLdas) {
      case 1:
        return eUUm4v9pNxp.evFylB5bmBNaI;
      case 2:
        return eUUm4v9pNxp.evdSxjbbDGT3o;
      case 3:
        return eUUm4v9pNxp.evWnj6Mbmo7fJ;
      case 4:
        return eUUm4v9pNxp.ev24twhcEZRoT;
      case 5:
        return eUUm4v9pNxp.evEM5iYtRFgp;
      case 6:
        return eUUm4v9pNxp.ev9V5FGb1KlZg;
      case 7:
      default:
        return eUUm4v9pNxp.evgmmeTLakF6;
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
class tSrXPsciX6q {
  final bool isCallable;
  final String showText;
  final String showTextColor;

  /// 1=online 2=in_call 3=busy 4=just_active 5=active_one_day_ago 6=active_tow_day_ago 7=other
  final eUUm4v9pNxp status;
  final String statusBgColor;
  final String statusColor;

  const tSrXPsciX6q({
    required this.isCallable,
    required this.showText,
    required this.showTextColor,
    required this.status,
    required this.statusBgColor,
    required this.statusColor,
  });

  factory tSrXPsciX6q.fromJson(Map<String, dynamic> pt5RdWb9LlfC) =>
      tSrXPsciX6q(
        isCallable: (pt5RdWb9LlfC[_obfStr(<int>[
              241,
              47,
              224,
              125,
              117,
              26,
              159,
              193,
              242,
              13,
              220,
              42
            ], <int>[
              69,
              255,
              3,
              81,
              134,
              194,
              84,
              36,
              142,
              244,
              158
            ], <int>[
              18,
              153,
              233,
              117,
              135,
              207,
              253,
              30,
              221,
              249,
              210,
              112,
              186,
              172,
              164,
              1
            ])] ??
            false) as bool,
        showText: (pt5RdWb9LlfC[_obfStr(<int>[
              190,
              204,
              193,
              245,
              196,
              16,
              140,
              125,
              254,
              55,
              146,
              107
            ], <int>[
              102,
              241,
              209,
              235,
              150,
              148,
              146,
              195,
              145
            ], <int>[
              220,
              53,
              93,
              117,
              177,
              172,
              138,
              21,
              212,
              126,
              155,
              197,
              75,
              210,
              44,
              59
            ])] ??
            '') as String,
        showTextColor: (pt5RdWb9LlfC[_obfStr(<int>[
              177,
              239,
              57,
              205,
              225,
              220,
              224,
              168,
              241,
              117,
              203,
              217
            ], <int>[
              114,
              4,
              5,
              5,
              216,
              155,
              194,
              200,
              54,
              40,
              80,
              226,
              211,
              133,
              1
            ], <int>[
              185,
              131,
              105,
              143,
              86,
              249,
              181,
              18,
              147,
              97,
              172,
              212,
              252,
              188,
              215,
              150
            ])] ??
            '') as String,
        status: eUUm4v9pNxp.fromCode((pt5RdWb9LlfC[_obfStr(<int>[
                  16,
                  138,
                  225,
                  42,
                  101,
                  130,
                  195,
                  215,
                  51,
                  250,
                  174,
                  116
                ], <int>[
                  176,
                  213,
                  2,
                  103,
                  55,
                  255
                ], <int>[
                  72,
                  49,
                  134,
                  159,
                  16,
                  107,
                  149,
                  154,
                  153,
                  165,
                  219,
                  45,
                  92,
                  60,
                  215,
                  226
                ])] as num? ??
                7)
            .toInt()),
        statusBgColor: (pt5RdWb9LlfC[_obfStr(<int>[
              15,
              78,
              9,
              236,
              182,
              164,
              154,
              197,
              152,
              216,
              244,
              122
            ], <int>[
              122,
              179,
              46,
              184,
              132,
              111,
              235,
              131,
              110,
              236,
              61,
              197,
              50,
              209,
              113
            ], <int>[
              186,
              139,
              165,
              66,
              196,
              228,
              7,
              187,
              33,
              33,
              215,
              1,
              153,
              209,
              71,
              16
            ])] ??
            '') as String,
        statusColor: (pt5RdWb9LlfC[_obfStr(<int>[
              194,
              129,
              152,
              95,
              132,
              133,
              216,
              193,
              94,
              154,
              61,
              231
            ], <int>[
              193,
              86,
              93,
              69,
              116,
              14,
              145,
              117,
              139,
              89,
              74,
              118
            ], <int>[
              48,
              50,
              114,
              140,
              84,
              0,
              29,
              110,
              77,
              152,
              24,
              166,
              74,
              122,
              224,
              110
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
