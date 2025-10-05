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

/// 通用的客户端展示状态模型与枚举

// Client show status（增强枚举，显式携带后端数值）
enum e9TG2hbgn9EF {
  evEA34ocYotJl(1),
  evuIBpmwZ2acb(2),
  evGTkY2bY73vR(3),
  evdUmRJbC8khz(4),
  evbBGih1niYG(5),
  evTQjjDbDrPbh(6),
  evqgG9fzXtleb(7);

  final int code;
  const e9TG2hbgn9EF(this.code);

  static e9TG2hbgn9EF fromCode(int pR5uUgx7ZP8) {
    switch (pR5uUgx7ZP8) {
      case 1:
        return e9TG2hbgn9EF.evEA34ocYotJl;
      case 2:
        return e9TG2hbgn9EF.evuIBpmwZ2acb;
      case 3:
        return e9TG2hbgn9EF.evGTkY2bY73vR;
      case 4:
        return e9TG2hbgn9EF.evdUmRJbC8khz;
      case 5:
        return e9TG2hbgn9EF.evbBGih1niYG;
      case 6:
        return e9TG2hbgn9EF.evTQjjDbDrPbh;
      case 7:
      default:
        return e9TG2hbgn9EF.evqgG9fzXtleb;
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
class t7OO7ibCaNMQ {
  final bool isCallable;
  final String showText;
  final String showTextColor;

  /// 1=online 2=in_call 3=busy 4=just_active 5=active_one_day_ago 6=active_tow_day_ago 7=other
  final e9TG2hbgn9EF status;
  final String statusBgColor;
  final String statusColor;

  const t7OO7ibCaNMQ({
    required this.isCallable,
    required this.showText,
    required this.showTextColor,
    required this.status,
    required this.statusBgColor,
    required this.statusColor,
  });

  factory t7OO7ibCaNMQ.fromJson(Map<String, dynamic> pj9LWFbFVuPcb) =>
      t7OO7ibCaNMQ(
        isCallable: (pj9LWFbFVuPcb[_obfStr(<int>[
              158,
              110,
              126,
              240,
              120,
              220,
              160,
              234,
              91,
              249,
              211,
              57
            ], <int>[
              130,
              80,
              62,
              16,
              240,
              224,
              204,
              230,
              117,
              197,
              208
            ], <int>[
              195,
              189,
              223,
              160,
              164,
              132,
              237,
              195,
              48,
              2,
              2,
              171,
              82,
              131,
              127,
              237
            ])] ??
            false) as bool,
        showText: (pj9LWFbFVuPcb[_obfStr(<int>[
              201,
              33,
              190,
              150,
              236,
              94,
              102,
              227,
              162,
              99,
              103,
              44
            ], <int>[
              217,
              232,
              86,
              29,
              223,
              71,
              180,
              235,
              228
            ], <int>[
              143,
              247,
              142,
              139,
              198,
              221,
              53,
              15,
              218,
              146,
              248,
              67,
              171,
              65,
              21,
              212
            ])] ??
            '') as String,
        showTextColor: (pj9LWFbFVuPcb[_obfStr(<int>[
              108,
              65,
              42,
              115,
              195,
              127,
              26,
              125,
              242,
              246,
              216,
              207
            ], <int>[
              209,
              141,
              145,
              68,
              10,
              158,
              65,
              128,
              110,
              174,
              199,
              149,
              235,
              8,
              39
            ], <int>[
              247,
              69,
              26,
              43,
              36,
              186,
              225,
              36,
              33,
              207,
              156,
              124,
              96,
              13,
              246,
              12
            ])] ??
            '') as String,
        status: e9TG2hbgn9EF.fromCode((pj9LWFbFVuPcb[_obfStr(<int>[
                  66,
                  72,
                  175,
                  203,
                  71,
                  34,
                  11,
                  13,
                  1,
                  135,
                  11,
                  72
                ], <int>[
                  212,
                  191,
                  33,
                  142,
                  195,
                  208
                ], <int>[
                  119,
                  20,
                  162,
                  72,
                  39,
                  30,
                  76,
                  51,
                  221,
                  219,
                  82,
                  91,
                  236,
                  229,
                  17,
                  74
                ])] as num? ??
                7)
            .toInt()),
        statusBgColor: (pj9LWFbFVuPcb[_obfStr(<int>[
              89,
              197,
              222,
              2,
              70,
              71,
              220,
              154,
              178,
              150,
              66,
              36
            ], <int>[
              192,
              114,
              121,
              85,
              166,
              168,
              56,
              152,
              46,
              200,
              245,
              221,
              85,
              77,
              182
            ], <int>[
              247,
              198,
              74,
              64,
              233,
              47,
              251,
              116,
              233,
              108,
              248,
              244,
              14,
              100,
              242,
              122
            ])] ??
            '') as String,
        statusColor: (pj9LWFbFVuPcb[_obfStr(<int>[
              77,
              114,
              88,
              173,
              79,
              57,
              174,
              135,
              236,
              212,
              176,
              108
            ], <int>[
              231,
              241,
              161,
              123,
              20,
              134,
              243,
              253,
              108,
              102,
              53,
              2
            ], <int>[
              4,
              55,
              234,
              169,
              16,
              35,
              151,
              215,
              145,
              184,
              235,
              242,
              61,
              88,
              112,
              234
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
