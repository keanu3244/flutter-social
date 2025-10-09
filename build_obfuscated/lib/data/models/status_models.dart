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

/// 通用的客户端展示状态模型与枚举

// Client show status（增强枚举，显式携带后端数值）
enum ef0WJSp6nMS {
  evnUIXicDSOjfb(1),
  evC3jbHzvXnM(2),
  evD2vXEbxEo2H(3),
  ev1B6Kscm3O68(4),
  evh9rg1yOPmI(5),
  evHkfavbQGd89(6),
  evYmK6OgMqJ6(7);

  final int code;
  const ef0WJSp6nMS(this.code);

  static ef0WJSp6nMS fromCode(int pkdLkDb0IoK) {
    switch (pkdLkDb0IoK) {
      case 1:
        return ef0WJSp6nMS.evnUIXicDSOjfb;
      case 2:
        return ef0WJSp6nMS.evC3jbHzvXnM;
      case 3:
        return ef0WJSp6nMS.evD2vXEbxEo2H;
      case 4:
        return ef0WJSp6nMS.ev1B6Kscm3O68;
      case 5:
        return ef0WJSp6nMS.evh9rg1yOPmI;
      case 6:
        return ef0WJSp6nMS.evHkfavbQGd89;
      case 7:
      default:
        return ef0WJSp6nMS.evYmK6OgMqJ6;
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
class tP6OoRapTt4 {
  final bool isCallable;
  final String showText;
  final String showTextColor;

  /// 1=online 2=in_call 3=busy 4=just_active 5=active_one_day_ago 6=active_tow_day_ago 7=other
  final ef0WJSp6nMS status;
  final String statusBgColor;
  final String statusColor;

  const tP6OoRapTt4({
    required this.isCallable,
    required this.showText,
    required this.showTextColor,
    required this.status,
    required this.statusBgColor,
    required this.statusColor,
  });

  factory tP6OoRapTt4.fromJson(Map<String, dynamic> p0IeihccKk55) =>
      tP6OoRapTt4(
        isCallable: (p0IeihccKk55[_obfStr(<int>[
              246,
              109,
              110,
              97,
              237,
              204,
              62,
              90,
              252,
              178,
              151,
              69
            ], <int>[
              78,
              166,
              222,
              109,
              23,
              39,
              117,
              97,
              8,
              57,
              204
            ], <int>[
              229,
              250,
              105,
              34,
              0,
              156,
              61,
              74,
              140,
              239,
              102,
              214,
              55,
              157,
              216,
              28
            ])] ??
            false) as bool,
        showText: (p0IeihccKk55[_obfStr(<int>[
              61,
              105,
              121,
              40,
              38,
              122,
              181,
              109,
              240,
              55,
              70,
              89
            ], <int>[
              204,
              33,
              17,
              70,
              33,
              5,
              157,
              182,
              114
            ], <int>[
              213,
              180,
              92,
              230,
              83,
              92,
              218,
              254,
              22,
              233,
              147,
              42,
              131,
              101,
              211,
              220
            ])] ??
            '') as String,
        showTextColor: (p0IeihccKk55[_obfStr(<int>[
              179,
              36,
              204,
              136,
              83,
              209,
              236,
              145,
              22,
              88,
              124,
              202
            ], <int>[
              81,
              68,
              214,
              233,
              52,
              147,
              79,
              210,
              187,
              128,
              161,
              112,
              45,
              212,
              88
            ], <int>[
              121,
              244,
              126,
              173,
              233,
              255,
              41,
              77,
              31,
              2,
              150,
              153,
              137,
              215,
              223,
              81
            ])] ??
            '') as String,
        status: ef0WJSp6nMS.fromCode((p0IeihccKk55[_obfStr(<int>[
                  237,
                  174,
                  3,
                  205,
                  75,
                  192,
                  204,
                  237,
                  76,
                  156,
                  50,
                  0
                ], <int>[
                  183,
                  114,
                  149,
                  143,
                  64,
                  23
                ], <int>[
                  51,
                  57,
                  145,
                  6,
                  235,
                  49,
                  93,
                  246,
                  44,
                  119,
                  39,
                  241,
                  50,
                  97,
                  48,
                  9
                ])] as num? ??
                7)
            .toInt()),
        statusBgColor: (p0IeihccKk55[_obfStr(<int>[
              40,
              231,
              14,
              74,
              136,
              170,
              170,
              150,
              143,
              77,
              145,
              247
            ], <int>[
              228,
              203,
              57,
              65,
              93,
              105,
              189,
              171,
              193,
              41,
              166,
              96,
              55,
              141,
              190
            ], <int>[
              39,
              124,
              209,
              13,
              197,
              82,
              172,
              198,
              33,
              65,
              48,
              246,
              222,
              158,
              201,
              193
            ])] ??
            '') as String,
        statusColor: (p0IeihccKk55[_obfStr(<int>[
              244,
              162,
              155,
              74,
              70,
              100,
              7,
              15,
              48,
              183,
              221,
              139
            ], <int>[
              84,
              16,
              194,
              117,
              198,
              105,
              164,
              164,
              105,
              3,
              61,
              65
            ], <int>[
              127,
              255,
              152,
              30,
              156,
              82,
              102,
              172,
              56,
              97,
              204,
              34,
              56,
              224,
              87,
              78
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
