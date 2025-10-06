import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import 'language_logic.dart';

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

class t1Ep5SbQtILS extends GetView<tpP5NHaGtzk> {
  const t1Ep5SbQtILS({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> options = [
      {
        'code': _obfStr(<int>[
          176,
          174,
          244,
          252,
          64,
          255,
          134,
          185,
          19,
          227,
          64,
          207
        ], <int>[
          142,
          77
        ], <int>[
          244,
          182,
          183,
          194,
          13,
          42,
          169,
          104,
          192,
          33,
          167,
          244,
          36,
          151,
          223,
          70
        ]),
        'label': tmECPabagQRf.languageEnglish.tr
      },
      {
        'code': _obfStr(<int>[
          108,
          42,
          227,
          56,
          13,
          212,
          125,
          60,
          60,
          241,
          153,
          198
        ], <int>[
          122,
          208
        ], <int>[
          66,
          77,
          16,
          20,
          140,
          61,
          65,
          55,
          86,
          244,
          81,
          32,
          54,
          192,
          91,
          7
        ]),
        'label': tmECPabagQRf.languageChinese.tr
      },
      {
        'code': _obfStr(<int>[
          107,
          88,
          129,
          185,
          27,
          117,
          45,
          92,
          125,
          45,
          224,
          247
        ], <int>[
          102,
          109
        ], <int>[
          42,
          6,
          193,
          231,
          246,
          30,
          172,
          32,
          219,
          224,
          82,
          106,
          145,
          212,
          80,
          162
        ]),
        'label': tmECPabagQRf.languageArabic.tr
      },
    ];

    return Scaffold(
      appBar: AppBar(title: Text(tmECPabagQRf.languageTitle.tr)),
      backgroundColor: Colors.white,
      body: Obx(
        () {
          // 直接在 Obx 中读取一次响应式，确保监听建立
          final selectedCode = controller.selected.value;
          return ListView.separated(
            itemCount: options.length,
            separatorBuilder: (_pytj1fbJWWwv, _pX7AqHS9fKo) =>
                const Divider(height: 1),
            itemBuilder: (pV41uXbqoItG, pdGezouJZi5) {
              final lF9oSVb2pVmg = options[pdGezouJZi5][_obfStr(<int>[
                147,
                137,
                9,
                39,
                201,
                55,
                4,
                178,
                120,
                246,
                213,
                110
              ], <int>[
                43,
                159,
                157,
                111
              ], <int>[
                189,
                0,
                219,
                91,
                164,
                100,
                80,
                3,
                61,
                123,
                57,
                152,
                184,
                159,
                181,
                145
              ])]!;
              final lnEvbrkOu6V = options[pdGezouJZi5][_obfStr(<int>[
                152,
                221,
                255,
                16,
                62,
                134,
                232,
                154,
                61,
                239,
                15,
                124
              ], <int>[
                143,
                228,
                182,
                1,
                237
              ], <int>[
                115,
                62,
                88,
                215,
                155,
                41,
                164,
                167,
                35,
                190,
                167,
                190,
                75,
                253,
                50,
                168
              ])]!;
              final lR22WccUZ1Sg = selectedCode == lF9oSVb2pVmg;
              return ListTile(
                title: Text(lnEvbrkOu6V),
                trailing: lR22WccUZ1Sg
                    ? const Icon(Icons.check, color: Colors.blue)
                    : null,
                onTap: () {
                  controller.choose(lF9oSVb2pVmg);
                  Get.rawSnackbar(
                    message: tmECPabagQRf.languageChanged.tr,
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
