import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import 'language_logic.dart';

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

class tyXWKHbMR1vf extends GetView<tMtAnyNZNJx> {
  const tyXWKHbMR1vf({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> options = [
      {
        'code': _obfStr(<int>[
          255,
          156,
          153,
          139,
          212,
          241,
          236,
          255,
          180,
          181,
          63,
          1
        ], <int>[
          42,
          54
        ], <int>[
          105,
          82,
          235,
          176,
          107,
          29,
          170,
          109,
          151,
          53,
          210,
          28,
          221,
          233,
          148,
          99
        ]),
        'label': tfuIwebYMTlw.languageEnglish.tr
      },
      {
        'code': _obfStr(<int>[
          195,
          55,
          50,
          80,
          174,
          72,
          239,
          248,
          174,
          50,
          84,
          100
        ], <int>[
          183,
          11
        ], <int>[
          84,
          67,
          12,
          209,
          145,
          147,
          188,
          196,
          173,
          170,
          203,
          204,
          129,
          214,
          130,
          251
        ]),
        'label': tfuIwebYMTlw.languageChinese.tr
      },
      {
        'code': _obfStr(<int>[
          52,
          147,
          182,
          66,
          122,
          134,
          201,
          181,
          42,
          167,
          157,
          116
        ], <int>[
          36,
          166
        ], <int>[
          131,
          151,
          8,
          229,
          69,
          86,
          150,
          36,
          140,
          151,
          66,
          46,
          121,
          88,
          148,
          216
        ]),
        'label': tfuIwebYMTlw.languageArabic.tr
      },
    ];

    return Scaffold(
      appBar: AppBar(title: Text(tfuIwebYMTlw.languageTitle.tr)),
      backgroundColor: Colors.white,
      body: Obx(
        () {
          // 直接在 Obx 中读取一次响应式，确保监听建立
          final selectedCode = controller.selected.value;
          return ListView.separated(
            itemCount: options.length,
            separatorBuilder: (_prkBYu3LGDc, _p14BvcbmcSg0) =>
                const Divider(height: 1),
            itemBuilder: (pzz5D0bWYOtib, pTsu0QRrIwh) {
              final l3emO7b4AIA3 = options[pTsu0QRrIwh][_obfStr(<int>[
                109,
                149,
                217,
                232,
                0,
                45,
                111,
                47,
                202,
                116,
                150,
                98
              ], <int>[
                170,
                208,
                33,
                194
              ], <int>[
                137,
                129,
                25,
                74,
                173,
                82,
                40,
                166,
                81,
                100,
                122,
                231,
                240,
                218,
                68,
                34
              ])]!;
              final lUvUccnCVDO = options[pTsu0QRrIwh][_obfStr(<int>[
                99,
                80,
                129,
                60,
                95,
                203,
                86,
                153,
                66,
                190,
                197,
                232
              ], <int>[
                94,
                156,
                4,
                147,
                22
              ], <int>[
                150,
                241,
                37,
                69,
                166,
                156,
                157,
                21,
                73,
                253,
                35,
                88,
                35,
                25,
                228,
                244
              ])]!;
              final lyKgRucL2nN9 = selectedCode == l3emO7b4AIA3;
              return ListTile(
                title: Text(lUvUccnCVDO),
                trailing: lyKgRucL2nN9
                    ? const Icon(Icons.check, color: Colors.blue)
                    : null,
                onTap: () {
                  controller.choose(l3emO7b4AIA3);
                  Get.rawSnackbar(
                    message: tfuIwebYMTlw.languageChanged.tr,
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
