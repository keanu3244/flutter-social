import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../i18n/index.dart';
import 'language_logic.dart';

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

class td6UZMbrQzeab extends GetView<ty8sRabpGbWF> {
  const td6UZMbrQzeab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> options = [
      {
        'code': _obfStr(<int>[
          7,
          176,
          249,
          241,
          64,
          23,
          227,
          23,
          234,
          39,
          209,
          218
        ], <int>[
          248,
          123
        ], <int>[
          138,
          88,
          62,
          147,
          63,
          126,
          230,
          21,
          118,
          68,
          248,
          16,
          25,
          32,
          208,
          47
        ]),
        'label': t04d77UscPe.languageEnglish.tr
      },
      {
        'code': _obfStr(<int>[
          251,
          155,
          254,
          250,
          67,
          232,
          0,
          184,
          160,
          104,
          61,
          205
        ], <int>[
          6,
          205
        ], <int>[
          131,
          155,
          248,
          229,
          216,
          7,
          216,
          59,
          44,
          215,
          132,
          255,
          31,
          87,
          188,
          16
        ]),
        'label': t04d77UscPe.languageChinese.tr
      },
      {
        'code': _obfStr(<int>[
          245,
          124,
          241,
          151,
          74,
          5,
          185,
          131,
          41,
          247,
          4,
          205
        ], <int>[
          84,
          152
        ], <int>[
          206,
          27,
          190,
          0,
          93,
          173,
          133,
          220,
          248,
          33,
          8,
          172,
          246,
          21,
          220,
          19
        ]),
        'label': t04d77UscPe.languageArabic.tr
      },
    ];

    return Scaffold(
      appBar: AppBar(title: Text(t04d77UscPe.languageTitle.tr)),
      backgroundColor: Colors.white,
      body: Obx(
        () {
          // 直接在 Obx 中读取一次响应式，确保监听建立
          final selectedCode = controller.selected.value;
          return ListView.separated(
            itemCount: options.length,
            separatorBuilder: (_p3lCWVcMfpA, _pdWxLvkrYgG) =>
                const Divider(height: 1),
            itemBuilder: (pxlYdzbslXxM, pjLcT7PWQpp) {
              final lYcQ3XbRaif4 = options[pjLcT7PWQpp][_obfStr(<int>[
                63,
                42,
                255,
                227,
                30,
                106,
                30,
                13,
                225,
                9,
                49,
                203
              ], <int>[
                199,
                35,
                250,
                33
              ], <int>[
                206,
                86,
                186,
                30,
                123,
                221,
                109,
                46,
                223,
                102,
                80,
                83,
                172,
                221,
                18,
                223
              ])]!;
              final lVftekFX3n8 = options[pjLcT7PWQpp][_obfStr(<int>[
                188,
                171,
                82,
                167,
                176,
                77,
                29,
                164,
                173,
                233,
                205,
                33
              ], <int>[
                12,
                32,
                13,
                196,
                202
              ], <int>[
                249,
                13,
                62,
                43,
                175,
                147,
                134,
                109,
                110,
                40,
                62,
                82,
                96,
                234,
                233,
                176
              ])]!;
              final lFb1KacixDMR = selectedCode == lYcQ3XbRaif4;
              return ListTile(
                title: Text(lVftekFX3n8),
                trailing: lFb1KacixDMR
                    ? const Icon(Icons.check, color: Colors.blue)
                    : null,
                onTap: () {
                  controller.choose(lYcQ3XbRaif4);
                  Get.rawSnackbar(
                    message: t04d77UscPe.languageChanged.tr,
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
