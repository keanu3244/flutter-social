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

/// 通用的客户端展示状态模型与枚举

// Client show status（增强枚举，显式携带后端数值）
enum efxSxNMFM0e {
  ev86csacKx5Mcb(1),
  evbcTojbZum6g(2),
  evLlQQncakRgw(3),
  evZBq44b1QloI(4),
  evcgvlbb3ElV0(5),
  evRA24Rb8gVCO(6),
  evd6ElMiWIxe(7);

  final int code;
  const efxSxNMFM0e(this.code);

  static efxSxNMFM0e fromCode(int pu8cbjRR5OX) {
    switch (pu8cbjRR5OX) {
      case 1:
        return efxSxNMFM0e.ev86csacKx5Mcb;
      case 2:
        return efxSxNMFM0e.evbcTojbZum6g;
      case 3:
        return efxSxNMFM0e.evLlQQncakRgw;
      case 4:
        return efxSxNMFM0e.evZBq44b1QloI;
      case 5:
        return efxSxNMFM0e.evcgvlbb3ElV0;
      case 6:
        return efxSxNMFM0e.evRA24Rb8gVCO;
      case 7:
      default:
        return efxSxNMFM0e.evd6ElMiWIxe;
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
class tRX9qOgNg6q {
  final bool isCallable;
  final String showText;
  final String showTextColor;

  /// 1=online 2=in_call 3=busy 4=just_active 5=active_one_day_ago 6=active_tow_day_ago 7=other
  final efxSxNMFM0e status;
  final String statusBgColor;
  final String statusColor;

  const tRX9qOgNg6q({
    required this.isCallable,
    required this.showText,
    required this.showTextColor,
    required this.status,
    required this.statusBgColor,
    required this.statusColor,
  });

  factory tRX9qOgNg6q.fromJson(Map<String, dynamic> pBFxOzb6ssVS) =>
      tRX9qOgNg6q(
        isCallable: (pBFxOzb6ssVS[_obfStr(<int>[
              75,
              127,
              225,
              37,
              52,
              218,
              80,
              199,
              247,
              235,
              224,
              106
            ], <int>[
              194,
              233,
              247,
              81,
              227,
              113,
              16,
              24,
              150,
              218,
              177
            ], <int>[
              48,
              241,
              183,
              210,
              19,
              130,
              14,
              117,
              34,
              18,
              167,
              114,
              232,
              151,
              78,
              103
            ])] ??
            false) as bool,
        showText: (pBFxOzb6ssVS[_obfStr(<int>[
              24,
              140,
              178,
              121,
              237,
              81,
              5,
              237,
              99,
              121,
              55,
              84
            ], <int>[
              203,
              99,
              216,
              32,
              69,
              108,
              20,
              199,
              76
            ], <int>[
              47,
              202,
              10,
              154,
              21,
              229,
              233,
              38,
              28,
              24,
              229,
              79,
              242,
              32,
              148,
              97
            ])] ??
            '') as String,
        showTextColor: (pBFxOzb6ssVS[_obfStr(<int>[
              134,
              116,
              144,
              123,
              17,
              224,
              163,
              25,
              187,
              160,
              237,
              117
            ], <int>[
              168,
              184,
              93,
              84,
              126,
              4,
              67,
              108,
              83,
              73,
              50,
              7,
              187,
              63,
              169
            ], <int>[
              23,
              21,
              126,
              104,
              99,
              141,
              9,
              253,
              251,
              183,
              239,
              232,
              105,
              101,
              141,
              149
            ])] ??
            '') as String,
        status: efxSxNMFM0e.fromCode((pBFxOzb6ssVS[_obfStr(<int>[
                  82,
                  131,
                  228,
                  0,
                  57,
                  47,
                  76,
                  187,
                  199,
                  244,
                  34,
                  65
                ], <int>[
                  15,
                  130,
                  101,
                  174,
                  244,
                  72
                ], <int>[
                  53,
                  5,
                  81,
                  23,
                  173,
                  125,
                  146,
                  65,
                  24,
                  215,
                  136,
                  178,
                  45,
                  145,
                  142,
                  163
                ])] as num? ??
                7)
            .toInt()),
        statusBgColor: (pBFxOzb6ssVS[_obfStr(<int>[
              64,
              149,
              236,
              78,
              232,
              74,
              160,
              1,
              122,
              171,
              133,
              157
            ], <int>[
              111,
              40,
              60,
              26,
              122,
              127,
              91,
              214,
              79,
              163,
              108,
              127,
              32,
              64,
              5
            ], <int>[
              182,
              146,
              200,
              246,
              100,
              25,
              61,
              17,
              46,
              88,
              117,
              25,
              25,
              104,
              146,
              179
            ])] ??
            '') as String,
        statusColor: (pBFxOzb6ssVS[_obfStr(<int>[
              19,
              148,
              209,
              239,
              28,
              171,
              136,
              211,
              162,
              109,
              130,
              166
            ], <int>[
              100,
              99,
              85,
              200,
              93,
              51,
              77,
              146,
              95,
              251,
              243,
              125
            ], <int>[
              24,
              67,
              57,
              60,
              97,
              183,
              133,
              196,
              194,
              219,
              255,
              178,
              29,
              3,
              217,
              71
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
