import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import 'language_logic.dart';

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

class tZxWmLbuFtTn extends GetView<tPnFTBc73Efb> {
  const tZxWmLbuFtTn({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> options = [
      {
        'code': _obfStr(<int>[
          71,
          24,
          23,
          101,
          51,
          52,
          106,
          225,
          109,
          37,
          198,
          195
        ], <int>[
          12,
          178
        ], <int>[
          67,
          209,
          70,
          36,
          148,
          144,
          19,
          0,
          252,
          142,
          180,
          155,
          120,
          42,
          51,
          123
        ]),
        'label': t6OiTSG7jKr.languageEnglish.tr
      },
      {
        'code': _obfStr(<int>[
          101,
          111,
          184,
          76,
          47,
          132,
          127,
          242,
          182,
          187,
          189,
          91
        ], <int>[
          133,
          73
        ], <int>[
          146,
          86,
          91,
          235,
          227,
          12,
          91,
          248,
          232,
          38,
          196,
          1,
          60,
          8,
          232,
          213
        ]),
        'label': t6OiTSG7jKr.languageChinese.tr
      },
      {
        'code': _obfStr(<int>[
          58,
          178,
          119,
          185,
          10,
          197,
          27,
          139,
          182,
          219,
          133,
          186
        ], <int>[
          119,
          216
        ], <int>[
          70,
          153,
          41,
          78,
          211,
          43,
          236,
          150,
          135,
          253,
          155,
          196,
          0,
          150,
          26,
          40
        ]),
        'label': t6OiTSG7jKr.languageArabic.tr
      },
    ];

    return Scaffold(
      appBar: AppBar(title: Text(t6OiTSG7jKr.languageTitle.tr)),
      backgroundColor: Colors.white,
      body: Obx(
        () {
          // 直接在 Obx 中读取一次响应式，确保监听建立
          final selectedCode = controller.selected.value;
          return ListView.separated(
            itemCount: options.length,
            separatorBuilder: (_pwr2bYgowFB, _pwsvr8Lqi4j) =>
                const Divider(height: 1),
            itemBuilder: (pLtLoob5F1hb, pwKum6PTlrhb) {
              final lIs0KobAHG7g = options[pwKum6PTlrhb][_obfStr(<int>[
                68,
                98,
                154,
                254,
                206,
                193,
                20,
                83,
                125,
                11,
                56,
                94
              ], <int>[
                99,
                57,
                214,
                105
              ], <int>[
                243,
                160,
                123,
                169,
                120,
                42,
                70,
                39,
                239,
                157,
                109,
                25,
                9,
                162,
                137,
                31
              ])]!;
              final lukhTeGGosgb = options[pwKum6PTlrhb][_obfStr(<int>[
                32,
                78,
                88,
                167,
                127,
                80,
                26,
                47,
                163,
                98,
                124,
                82
              ], <int>[
                83,
                34,
                252,
                20,
                165
              ], <int>[
                46,
                159,
                72,
                232,
                161,
                91,
                232,
                247,
                78,
                167,
                89,
                162,
                6,
                128,
                244,
                191
              ])]!;
              final lG65mSbf9aq4 = selectedCode == lIs0KobAHG7g;
              return ListTile(
                title: Text(lukhTeGGosgb),
                trailing: lG65mSbf9aq4
                    ? const Icon(Icons.check, color: Colors.blue)
                    : null,
                onTap: () {
                  controller.choose(lIs0KobAHG7g);
                  Get.rawSnackbar(
                    message: t6OiTSG7jKr.languageChanged.tr,
                    duration: const Duration(milliseconds: 800),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
