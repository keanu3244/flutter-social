import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import 'language_logic.dart';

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

class tryMBicT0Md5 extends GetView<tmjIrgbv3OjX> {
  const tryMBicT0Md5({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> options = [
      {
        'code': _obfStr(<int>[
          227,
          34,
          81,
          140,
          111,
          13,
          101,
          241,
          29,
          36,
          1,
          4
        ], <int>[
          105,
          171
        ], <int>[
          97,
          21,
          124,
          234,
          2,
          10,
          0,
          113,
          163,
          255,
          26,
          196,
          116,
          248,
          221,
          85
        ]),
        'label': tisVcXJ1jBw.languageEnglish.tr
      },
      {
        'code': _obfStr(<int>[
          223,
          97,
          122,
          121,
          155,
          106,
          224,
          250,
          137,
          144,
          236,
          116
        ], <int>[
          225,
          133
        ], <int>[
          88,
          172,
          222,
          212,
          148,
          50,
          81,
          20,
          159,
          31,
          238,
          126,
          45,
          27,
          173,
          189
        ]),
        'label': tisVcXJ1jBw.languageChinese.tr
      },
      {
        'code': _obfStr(<int>[
          38,
          43,
          172,
          2,
          79,
          100,
          58,
          125,
          28,
          75,
          66,
          18
        ], <int>[
          81,
          9
        ], <int>[
          59,
          4,
          142,
          38,
          133,
          229,
          188,
          225,
          223,
          220,
          231,
          207,
          25,
          4,
          170,
          128
        ]),
        'label': tisVcXJ1jBw.languageArabic.tr
      },
    ];

    return Scaffold(
      appBar: AppBar(title: Text(tisVcXJ1jBw.languageTitle.tr)),
      backgroundColor: Colors.white,
      body: Obx(
        () {
          // 直接在 Obx 中读取一次响应式，确保监听建立
          final selectedCode = controller.selected.value;
          return ListView.separated(
            itemCount: options.length,
            separatorBuilder: (_pniIf1sHkMp, _pP1oz58Jo4t) =>
                const Divider(height: 1),
            itemBuilder: (pat9b4b0FIff, pKxZk07M3wy) {
              final lE9mcicPjruL = options[pKxZk07M3wy][_obfStr(<int>[
                41,
                242,
                170,
                140,
                130,
                155,
                110,
                221,
                170,
                86,
                1,
                99
              ], <int>[
                229,
                112,
                113,
                219
              ], <int>[
                184,
                74,
                216,
                43,
                44,
                46,
                115,
                250,
                69,
                228,
                24,
                129,
                206,
                154,
                106,
                48
              ])]!;
              final lrq233oQhVA = options[pKxZk07M3wy][_obfStr(<int>[
                103,
                155,
                58,
                127,
                248,
                55,
                62,
                180,
                251,
                7,
                119,
                211
              ], <int>[
                69,
                21,
                27,
                170,
                119
              ], <int>[
                195,
                3,
                19,
                126,
                194,
                236,
                87,
                138,
                90,
                11,
                126,
                196,
                13,
                36,
                87,
                12
              ])]!;
              final lwuG8wb4Xg4s = selectedCode == lE9mcicPjruL;
              return ListTile(
                title: Text(lrq233oQhVA),
                trailing: lwuG8wb4Xg4s
                    ? const Icon(Icons.check, color: Colors.blue)
                    : null,
                onTap: () {
                  controller.choose(lE9mcicPjruL);
                  Get.rawSnackbar(
                    message: tisVcXJ1jBw.languageChanged.tr,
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
