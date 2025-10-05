import 'package:flutter/material.dart';
import 'device_info_utils.dart';
import 'device_info_model.dart';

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

/// 设备信息使用示例
class tMQ9AKcEF2ib {
  /// 获取完整设备信息示例
  static Future<void> getAllDeviceInfoExample() async {
    try {
      final txfBFpcrxBn lxIPgNboacEF = await twTDeWYUmZ1.getAllDeviceInfo();
      debugPrint('完整设备信息: $lxIPgNboacEF');
      debugPrint('设备型号: ${lxIPgNboacEF.deviceModel}');
      debugPrint('系统版本: ${lxIPgNboacEF.iosInfo?.systemVersion}');
      debugPrint('应用版本: ${lxIPgNboacEF.appInfo.fullVersion}');
    } catch (e) {
      debugPrint('获取设备信息失败: $e');
    }
  }

  /// 获取设备ID示例
  static Future<void> getDeviceIdExample() async {
    final String lHgcRgbkkY1V = await twTDeWYUmZ1.getDeviceId();
    debugPrint('设备ID: $lHgcRgbkkY1V');
  }

  /// 获取应用信息示例
  static Future<void> getAppInfoExample() async {
    try {
      final tNG6LesSTrB lnlWAH1O4pP = await twTDeWYUmZ1.getAppInfo();
      debugPrint('应用名称: ${lnlWAH1O4pP.appName}');
      debugPrint('包名: ${lnlWAH1O4pP.packageName}');
      debugPrint('版本: ${lnlWAH1O4pP.fullVersion}');
      debugPrint('构建签名: ${lnlWAH1O4pP.buildSignature}');
      if (lnlWAH1O4pP.installerStore != null) {
        debugPrint('安装来源: ${lnlWAH1O4pP.installerStore}');
      }
    } catch (e) {
      debugPrint('获取应用信息失败: $e');
    }
  }

  /// 获取Android设备信息示例
  static Future<void> getAndroidDeviceInfoExample() async {
    try {
      final tmxRHDb3tLXab? lqbxM0bhFNuy =
          await twTDeWYUmZ1.getAndroidDeviceInfo();
      if (lqbxM0bhFNuy != null) {
        debugPrint('Android设备信息: $lqbxM0bhFNuy');
        debugPrint('设备型号: ${lqbxM0bhFNuy.deviceModel}');
        debugPrint('制造商: ${lqbxM0bhFNuy.manufacturer}');
        debugPrint('系统版本: ${lqbxM0bhFNuy.fullSystemVersion}');
        debugPrint('SDK版本: ${lqbxM0bhFNuy.sdkInt}');
        debugPrint('是否真机: ${lqbxM0bhFNuy.isPhysicalDevice}');
      } else {
        debugPrint(_obfStr(<int>[
          50,
          97,
          29,
          68,
          103,
          98,
          157,
          73,
          20,
          150,
          130,
          15
        ], <int>[
          244,
          94,
          225,
          135,
          146,
          33,
          220,
          80,
          142,
          231,
          143,
          166,
          40
        ], <int>[
          182,
          173,
          139,
          67,
          243,
          64,
          89,
          172,
          127,
          220,
          161,
          29,
          141,
          171,
          25,
          175
        ]));
      }
    } catch (e) {
      debugPrint('获取Android设备信息失败: $e');
    }
  }

  /// 获取iOS设备信息示例
  static Future<void> getIOSDeviceInfoExample() async {
    try {
      final tdxnsyb2j7Ef? lmhzujc90cFY = await twTDeWYUmZ1.getIOSDeviceInfo();
      if (lmhzujc90cFY != null) {
        debugPrint('iOS设备信息: $lmhzujc90cFY');
        debugPrint('设备名称: ${lmhzujc90cFY.name}');
        debugPrint('设备型号: ${lmhzujc90cFY.model}');
        debugPrint('系统版本: ${lmhzujc90cFY.fullSystemVersion}');
        debugPrint('本地化型号: ${lmhzujc90cFY.localizedModel}');
        debugPrint('是否真机: ${lmhzujc90cFY.isPhysicalDevice}');
        debugPrint('机器类型: ${lmhzujc90cFY.utsname.machine}');
      } else {
        debugPrint(_obfStr(<int>[
          91,
          67,
          59,
          199,
          205,
          229,
          111,
          77,
          102,
          71,
          85,
          151
        ], <int>[
          183,
          180,
          233,
          139,
          60,
          207,
          135,
          182,
          252
        ], <int>[
          134,
          187,
          55,
          38,
          67,
          80,
          227,
          244,
          246,
          88,
          17,
          198,
          88,
          176,
          240,
          211
        ]));
      }
    } catch (e) {
      debugPrint('获取iOS设备信息失败: $e');
    }
  }
}

/// Flutter Widget 中使用设备信息的示例
class t21nSrbMpY4D extends StatefulWidget {
  const t21nSrbMpY4D({super.key});

  @override
  State<t21nSrbMpY4D> createState() => _t6aW6VmiVcQ();
}

class _t6aW6VmiVcQ extends State<t21nSrbMpY4D> {
  txfBFpcrxBn? deviceInfo;
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _mG7HUcbEpLOU();
  }

  Future<void> _mG7HUcbEpLOU() async {
    try {
      setState(() {
        isLoading = true;
        error = null;
      });

      final lfzpEtcelC5R = await twTDeWYUmZ1.getAllDeviceInfo();
      setState(() {
        deviceInfo = lfzpEtcelC5R;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('设备信息')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('获取设备信息失败: $error'),
                      ElevatedButton(
                          onPressed: _mG7HUcbEpLOU, child: const Text('重试')),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _miDICkb9vzmjb(_obfStr(<int>[
                        3,
                        191,
                        226,
                        153,
                        186,
                        210,
                        108,
                        78,
                        2,
                        180,
                        208,
                        145
                      ], <int>[
                        143,
                        10,
                        238,
                        100
                      ], <int>[
                        62,
                        17,
                        34,
                        72,
                        17,
                        215,
                        100,
                        85,
                        52,
                        85,
                        101,
                        86,
                        38,
                        17,
                        174,
                        119
                      ])),
                      _mE5KnW8BBRcb(
                          _obfStr(<int>[
                            229,
                            160,
                            51,
                            90,
                            51,
                            1,
                            218,
                            89,
                            108,
                            187,
                            101,
                            23
                          ], <int>[
                            218,
                            92
                          ], <int>[
                            28,
                            105,
                            249,
                            193,
                            198,
                            51,
                            207,
                            35,
                            196,
                            95,
                            47,
                            67,
                            25,
                            86,
                            232,
                            228
                          ]),
                          deviceInfo!.platform),
                      _mE5KnW8BBRcb(
                          _obfStr(<int>[
                            0,
                            140,
                            103,
                            85,
                            29,
                            94,
                            47,
                            161,
                            91,
                            33,
                            119,
                            124
                          ], <int>[
                            232,
                            46,
                            188,
                            192
                          ], <int>[
                            202,
                            17,
                            115,
                            243,
                            154,
                            253,
                            186,
                            91,
                            194,
                            165,
                            34,
                            227,
                            54,
                            17,
                            84,
                            234
                          ]),
                          deviceInfo!.udid),
                      _mE5KnW8BBRcb(
                          _obfStr(<int>[
                            67,
                            38,
                            124,
                            244,
                            205,
                            82,
                            201,
                            56,
                            48,
                            87,
                            11,
                            123
                          ], <int>[
                            130,
                            34,
                            23,
                            12
                          ], <int>[
                            18,
                            176,
                            203,
                            127,
                            22,
                            96,
                            45,
                            80,
                            64,
                            126,
                            63,
                            217,
                            221,
                            182,
                            3,
                            250
                          ]),
                          deviceInfo!.deviceModel),
                      _mE5KnW8BBRcb(
                          _obfStr(<int>[
                            177,
                            89,
                            157,
                            63,
                            34,
                            242,
                            21,
                            155,
                            165,
                            129,
                            11,
                            172
                          ], <int>[
                            238,
                            201,
                            131,
                            189
                          ], <int>[
                            235,
                            76,
                            221,
                            251,
                            135,
                            248,
                            36,
                            178,
                            226,
                            22,
                            125,
                            120,
                            19,
                            44,
                            51,
                            5
                          ]),
                          deviceInfo!.iosInfo?.systemVersion ?? ''),
                      _mE5KnW8BBRcb(
                          _obfStr(<int>[
                            217,
                            42,
                            191,
                            46,
                            156,
                            194,
                            42,
                            24,
                            248,
                            107,
                            154,
                            13
                          ], <int>[
                            3,
                            42,
                            79,
                            120
                          ], <int>[
                            239,
                            123,
                            99,
                            9,
                            137,
                            124,
                            166,
                            193,
                            129,
                            96,
                            55,
                            90,
                            201,
                            103,
                            197,
                            39
                          ]),
                          deviceInfo!.isPhysicalDevice
                              ? _obfStr(<int>[
                                  255,
                                  149,
                                  50,
                                  46,
                                  11,
                                  254,
                                  250,
                                  178,
                                  150,
                                  95,
                                  143,
                                  21
                                ], <int>[
                                  142
                                ], <int>[
                                  134,
                                  231,
                                  247,
                                  72,
                                  201,
                                  167,
                                  0,
                                  39,
                                  131,
                                  224,
                                  188,
                                  64,
                                  30,
                                  152,
                                  54,
                                  30
                                ])
                              : _obfStr(<int>[
                                  110,
                                  57,
                                  31,
                                  61,
                                  147,
                                  250,
                                  133,
                                  148,
                                  218,
                                  167,
                                  130,
                                  116
                                ], <int>[
                                  147
                                ], <int>[
                                  149,
                                  223,
                                  154,
                                  168,
                                  245,
                                  165,
                                  35,
                                  20,
                                  76,
                                  250,
                                  137,
                                  108,
                                  252,
                                  31,
                                  90,
                                  178
                                ])),
                      const SizedBox(height: 20),
                      _miDICkb9vzmjb(_obfStr(<int>[
                        181,
                        83,
                        84,
                        24,
                        13,
                        91,
                        97,
                        23,
                        69,
                        23,
                        198,
                        125
                      ], <int>[
                        161,
                        59,
                        52,
                        47
                      ], <int>[
                        238,
                        86,
                        167,
                        11,
                        252,
                        95,
                        225,
                        84,
                        189,
                        75,
                        75,
                        233,
                        74,
                        151,
                        195,
                        66
                      ])),
                      _mE5KnW8BBRcb(
                          _obfStr(<int>[
                            122,
                            96,
                            250,
                            88,
                            21,
                            101,
                            229,
                            95,
                            20,
                            214,
                            167,
                            112
                          ], <int>[
                            189,
                            14,
                            9,
                            206
                          ], <int>[
                            70,
                            208,
                            77,
                            126,
                            96,
                            225,
                            187,
                            77,
                            255,
                            15,
                            106,
                            31,
                            154,
                            212,
                            208,
                            119
                          ]),
                          deviceInfo!.appInfo.appName),
                      _mE5KnW8BBRcb(
                          _obfStr(<int>[
                            71,
                            37,
                            70,
                            245,
                            235,
                            106,
                            126,
                            26,
                            75,
                            100,
                            177,
                            206
                          ], <int>[
                            172,
                            188
                          ], <int>[
                            49,
                            42,
                            100,
                            39,
                            203,
                            189,
                            192,
                            162,
                            58,
                            171,
                            188,
                            88,
                            52,
                            253,
                            225,
                            205
                          ]),
                          deviceInfo!.appInfo.packageName),
                      _mE5KnW8BBRcb(
                          _obfStr(<int>[
                            142,
                            146,
                            21,
                            103,
                            76,
                            233,
                            192,
                            183,
                            147,
                            114,
                            156,
                            183
                          ], <int>[
                            96,
                            209
                          ], <int>[
                            179,
                            138,
                            116,
                            198,
                            171,
                            10,
                            26,
                            200,
                            137,
                            40,
                            10,
                            247,
                            154,
                            127,
                            158,
                            227
                          ]),
                          deviceInfo!.appInfo.fullVersion),
                      _mE5KnW8BBRcb(
                          _obfStr(<int>[
                            22,
                            10,
                            42,
                            133,
                            153,
                            122,
                            221,
                            197,
                            47,
                            229,
                            111,
                            186
                          ], <int>[
                            29,
                            240,
                            196,
                            83
                          ], <int>[
                            82,
                            10,
                            58,
                            4,
                            156,
                            215,
                            165,
                            12,
                            150,
                            106,
                            181,
                            223,
                            206,
                            47,
                            76,
                            221
                          ]),
                          deviceInfo!.appInfo.buildSignature),
                      if (deviceInfo!.appInfo.installerStore != null)
                        _mE5KnW8BBRcb(
                            _obfStr(<int>[
                              50,
                              159,
                              124,
                              186,
                              217,
                              183,
                              82,
                              28,
                              77,
                              65,
                              153,
                              170
                            ], <int>[
                              170,
                              148,
                              112,
                              136
                            ], <int>[
                              119,
                              118,
                              57,
                              216,
                              178,
                              210,
                              65,
                              42,
                              71,
                              72,
                              120,
                              171,
                              49,
                              141,
                              62,
                              128
                            ]),
                            deviceInfo!.appInfo.installerStore!),
                      if (deviceInfo!.androidInfo != null) ...[
                        const SizedBox(height: 20),
                        _miDICkb9vzmjb(_obfStr(<int>[
                          145,
                          127,
                          198,
                          48,
                          14,
                          134,
                          57,
                          145,
                          140,
                          88,
                          218,
                          224
                        ], <int>[
                          21,
                          112,
                          95,
                          218,
                          250,
                          225,
                          17,
                          234,
                          184,
                          236,
                          54
                        ], <int>[
                          227,
                          189,
                          224,
                          20,
                          220,
                          232,
                          123,
                          19,
                          192,
                          154,
                          131,
                          219,
                          97,
                          220,
                          245,
                          189
                        ])),
                        _mE5KnW8BBRcb(
                            _obfStr(<int>[
                              79,
                              44,
                              85,
                              82,
                              180,
                              146,
                              187,
                              108,
                              230,
                              31,
                              244,
                              77
                            ], <int>[
                              164,
                              153
                            ], <int>[
                              227,
                              139,
                              243,
                              198,
                              32,
                              44,
                              133,
                              150,
                              191,
                              78,
                              214,
                              136,
                              0,
                              76,
                              127,
                              166
                            ]),
                            deviceInfo!.androidInfo!.brand),
                        _mE5KnW8BBRcb(
                            _obfStr(<int>[
                              232,
                              106,
                              217,
                              16,
                              196,
                              191,
                              201,
                              71,
                              70,
                              154,
                              15,
                              167
                            ], <int>[
                              227,
                              102,
                              68
                            ], <int>[
                              120,
                              18,
                              161,
                              60,
                              174,
                              8,
                              240,
                              83,
                              99,
                              49,
                              123,
                              6,
                              23,
                              84,
                              8,
                              109
                            ]),
                            deviceInfo!.androidInfo!.manufacturer),
                        _mE5KnW8BBRcb(
                            _obfStr(<int>[
                              37,
                              208,
                              108,
                              169,
                              131,
                              45,
                              231,
                              234,
                              157,
                              204,
                              31,
                              12
                            ], <int>[
                              125,
                              47
                            ], <int>[
                              154,
                              188,
                              156,
                              251,
                              136,
                              184,
                              73,
                              123,
                              228,
                              11,
                              50,
                              122,
                              235,
                              190,
                              153,
                              219
                            ]),
                            deviceInfo!.androidInfo!.product),
                        _mE5KnW8BBRcb(
                            _obfStr(<int>[
                              17,
                              183,
                              55,
                              116,
                              159,
                              172,
                              192,
                              2,
                              136,
                              57,
                              241,
                              35
                            ], <int>[
                              139,
                              40
                            ], <int>[
                              93,
                              145,
                              7,
                              71,
                              142,
                              219,
                              171,
                              152,
                              172,
                              107,
                              117,
                              161,
                              48,
                              100,
                              106,
                              61
                            ]),
                            deviceInfo!.androidInfo!.hardware),
                        _mE5KnW8BBRcb(
                            _obfStr(<int>[
                              77,
                              243,
                              247,
                              105,
                              114,
                              106,
                              215,
                              183,
                              246,
                              248,
                              214,
                              52
                            ], <int>[
                              98,
                              100,
                              115,
                              12,
                              115
                            ], <int>[
                              33,
                              239,
                              177,
                              206,
                              230,
                              0,
                              157,
                              235,
                              27,
                              180,
                              23,
                              146,
                              146,
                              150,
                              145,
                              38
                            ]),
                            deviceInfo!.androidInfo!.sdkInt.toString()),
                        _mE5KnW8BBRcb(
                            _obfStr(<int>[
                              110,
                              252,
                              133,
                              247,
                              5,
                              8,
                              109,
                              41,
                              255,
                              92,
                              224,
                              255
                            ], <int>[
                              254,
                              198,
                              99,
                              80,
                              234,
                              193,
                              4,
                              193,
                              72,
                              205
                            ], <int>[
                              252,
                              113,
                              226,
                              53,
                              181,
                              97,
                              83,
                              204,
                              149,
                              26,
                              205,
                              93,
                              147,
                              182,
                              101,
                              18
                            ]),
                            deviceInfo!.androidInfo!.androidId),
                      ],
                      if (deviceInfo!.iosInfo != null) ...[
                        const SizedBox(height: 20),
                        _miDICkb9vzmjb(_obfStr(<int>[
                          60,
                          164,
                          161,
                          205,
                          9,
                          221,
                          148,
                          23,
                          204,
                          23,
                          170,
                          150
                        ], <int>[
                          73,
                          206,
                          240,
                          50,
                          178,
                          236,
                          80
                        ], <int>[
                          214,
                          232,
                          90,
                          224,
                          147,
                          27,
                          108,
                          238,
                          86,
                          48,
                          84,
                          254,
                          191,
                          79,
                          36,
                          92
                        ])),
                        _mE5KnW8BBRcb(
                            _obfStr(<int>[
                              48,
                              112,
                              97,
                              248,
                              85,
                              134,
                              104,
                              100,
                              104,
                              244,
                              238,
                              176
                            ], <int>[
                              98,
                              80,
                              246,
                              32
                            ], <int>[
                              0,
                              61,
                              104,
                              181,
                              194,
                              112,
                              227,
                              154,
                              37,
                              235,
                              169,
                              16,
                              90,
                              28,
                              173,
                              91
                            ]),
                            deviceInfo!.iosInfo!.name),
                        _mE5KnW8BBRcb(
                            _obfStr(<int>[
                              95,
                              129,
                              102,
                              255,
                              165,
                              209,
                              118,
                              227,
                              211,
                              50,
                              187,
                              248
                            ], <int>[
                              64,
                              217,
                              230,
                              153,
                              22
                            ], <int>[
                              46,
                              107,
                              73,
                              126,
                              75,
                              116,
                              128,
                              89,
                              87,
                              240,
                              238,
                              235,
                              118,
                              64,
                              83,
                              149
                            ]),
                            deviceInfo!.iosInfo!.localizedModel),
                        _mE5KnW8BBRcb(
                            _obfStr(<int>[
                              12,
                              89,
                              62,
                              132,
                              209,
                              177,
                              115,
                              50,
                              109,
                              240,
                              14,
                              166
                            ], <int>[
                              72,
                              82,
                              244,
                              183
                            ], <int>[
                              251,
                              238,
                              98,
                              200,
                              141,
                              37,
                              29,
                              136,
                              149,
                              229,
                              166,
                              216,
                              213,
                              144,
                              115,
                              125
                            ]),
                            deviceInfo!.iosInfo!.utsname.machine),
                        if (deviceInfo!.iosInfo!.identifierForVendor != null)
                          _mE5KnW8BBRcb(
                              _obfStr(<int>[
                                152,
                                48,
                                142,
                                23,
                                121,
                                90,
                                110,
                                144,
                                73,
                                108,
                                245,
                                42
                              ], <int>[
                                199,
                                251,
                                197,
                                156,
                                179
                              ], <int>[
                                188,
                                90,
                                125,
                                19,
                                96,
                                130,
                                14,
                                177,
                                125,
                                13,
                                117,
                                174,
                                128,
                                25,
                                140,
                                224
                              ]),
                              deviceInfo!.iosInfo!.identifierForVendor!),
                      ],
                      const SizedBox(height: 20),
                      _miDICkb9vzmjb(_obfStr(<int>[
                        77,
                        18,
                        156,
                        158,
                        113,
                        175,
                        97,
                        96,
                        81,
                        60,
                        73,
                        5
                      ], <int>[
                        151,
                        190,
                        70,
                        5
                      ], <int>[
                        141,
                        42,
                        213,
                        208,
                        239,
                        153,
                        190,
                        77,
                        150,
                        148,
                        173,
                        187,
                        87,
                        2,
                        222,
                        59
                      ])),
                      _mE5KnW8BBRcb(
                        _obfStr(<int>[
                          225,
                          173,
                          237,
                          5,
                          226,
                          130,
                          92,
                          37,
                          170,
                          143,
                          247,
                          173
                        ], <int>[
                          24,
                          50,
                          199,
                          244
                        ], <int>[
                          183,
                          93,
                          4,
                          102,
                          112,
                          220,
                          88,
                          131,
                          143,
                          72,
                          1,
                          231,
                          185,
                          24,
                          29,
                          17
                        ]),
                        '${deviceInfo!.timestamp.year}-${deviceInfo!.timestamp.month.toString().padLeft(2, _obfStr(<int>[
                                  228,
                                  160,
                                  144,
                                  215,
                                  195,
                                  96,
                                  11,
                                  187,
                                  131,
                                  124,
                                  112,
                                  169
                                ], <int>[
                                  61
                                ], <int>[
                                  180,
                                  204,
                                  60,
                                  182,
                                  236,
                                  81,
                                  62,
                                  27,
                                  65,
                                  59,
                                  52,
                                  204,
                                  11,
                                  50,
                                  43,
                                  103
                                ]))}-${deviceInfo!.timestamp.day.toString().padLeft(2, _obfStr(<int>[148, 73, 49, 246, 215, 168, 248, 9, 160, 35, 9, 109], <int>[5], <int>[12, 179, 232, 228, 147, 12, 57, 38, 170, 186, 40, 29, 90, 36, 113, 120]))} '
                        '${deviceInfo!.timestamp.hour.toString().padLeft(2, _obfStr(<int>[
                                  242,
                                  82,
                                  253,
                                  190,
                                  121,
                                  54,
                                  235,
                                  252,
                                  170,
                                  16,
                                  42,
                                  55
                                ], <int>[
                                  114
                                ], <int>[
                                  247,
                                  18,
                                  215,
                                  132,
                                  53,
                                  128,
                                  195,
                                  125,
                                  2,
                                  11,
                                  255,
                                  45,
                                  40,
                                  7,
                                  199,
                                  88
                                ]))}:${deviceInfo!.timestamp.minute.toString().padLeft(2, _obfStr(<int>[106, 64, 18, 150, 44, 85, 37, 210, 134, 24, 158, 176], <int>[78], <int>[24, 30, 65, 12, 24, 115, 190, 27, 217, 87, 74, 244, 55, 99, 115, 66]))}:${deviceInfo!.timestamp.second.toString().padLeft(2, _obfStr(<int>[250, 128, 191, 205, 37, 153, 179, 9, 102, 151, 241, 57], <int>[32], <int>[238, 46, 142, 217, 85, 255, 254, 81, 19, 134, 253, 76, 91, 12, 22, 137]))}',
                      ),
                    ],
                  ),
                ),
      floatingActionButton: FloatingActionButton(
          onPressed: _mG7HUcbEpLOU, child: const Icon(Icons.refresh)),
    );
  }

  Widget _miDICkb9vzmjb(String p9QCAmeATw5) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        p9QCAmeATw5,
        style: const TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
      ),
    );
  }

  Widget _mE5KnW8BBRcb(String p30a1pcerQEt, String pi6cobcADGN7) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$p30a1pcerQEt:',
              style: const TextStyle(
                  fontWeight: FontWeight.w500, color: Colors.grey),
            ),
          ),
          Expanded(
              child: Text(pi6cobcADGN7, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}

/// 在应用启动时收集设备信息的示例
class tOjvzBbswvXeb {
  static Future<txfBFpcrxBn?> collectDeviceInfo() async {
    try {
      final lIwLRWbSF2ng = await twTDeWYUmZ1.getAllDeviceInfo();

      debugPrint(_obfStr(<int>[
        57,
        120,
        15,
        130,
        107,
        87,
        182,
        192,
        35,
        177,
        72,
        123
      ], <int>[
        179,
        115,
        165,
        10,
        248,
        1,
        130,
        9,
        133
      ], <int>[
        73,
        203,
        34,
        208,
        230,
        74,
        225,
        10,
        126,
        12,
        146,
        88,
        235,
        94,
        158,
        98
      ]));
      debugPrint('- 设备ID: ${lIwLRWbSF2ng.udid}');
      debugPrint('- 设备型号: ${lIwLRWbSF2ng.deviceModel}');
      debugPrint('- 系统版本: ${lIwLRWbSF2ng.iosInfo?.systemVersion}');
      debugPrint('- 应用版本: ${lIwLRWbSF2ng.appInfo.fullVersion}');
      debugPrint('- 是否真机: ${lIwLRWbSF2ng.isPhysicalDevice}');

      return lIwLRWbSF2ng;
    } catch (e) {
      debugPrint('收集设备信息失败: $e');
      return null;
    }
  }

  /// 构建用于发送到服务器的设备信息负载
  static Map<String, dynamic> buildDevicePayload(txfBFpcrxBn pi5OGCbInjb6) {
    final lOGGDfb9Jz8A = {
      'device_id': pi5OGCbInjb6.udid,
      'platform': pi5OGCbInjb6.platform,
      'device_model': pi5OGCbInjb6.deviceModel,
      'system_version': pi5OGCbInjb6.iosInfo?.systemVersion,
      'is_physical_device': pi5OGCbInjb6.isPhysicalDevice,
      'app_name': pi5OGCbInjb6.appInfo.appName,
      'app_version': pi5OGCbInjb6.appInfo.fullVersion,
      'package_name': pi5OGCbInjb6.appInfo.packageName,
      'timestamp': pi5OGCbInjb6.timestamp.millisecondsSinceEpoch,
    };

    if (pi5OGCbInjb6.androidInfo != null) {
      lOGGDfb9Jz8A.addAll({
        'android_brand': pi5OGCbInjb6.androidInfo!.brand,
        'android_manufacturer': pi5OGCbInjb6.androidInfo!.manufacturer,
        'android_sdk_int': pi5OGCbInjb6.androidInfo!.sdkInt,
        'android_id': pi5OGCbInjb6.androidInfo!.androidId,
      });
    }

    if (pi5OGCbInjb6.iosInfo != null) {
      final ldkKDxgPnKU = {
        'ios_name': pi5OGCbInjb6.iosInfo!.name,
        'ios_machine': pi5OGCbInjb6.iosInfo!.utsname.machine
      };

      if (pi5OGCbInjb6.iosInfo!.identifierForVendor != null) {
        ldkKDxgPnKU[_obfStr(<int>[
          1,
          230,
          101,
          200,
          16,
          202,
          3,
          183,
          123,
          26,
          239,
          72
        ], <int>[
          103,
          161,
          147,
          25,
          3,
          94,
          15,
          228,
          153,
          239,
          84,
          141,
          171
        ], <int>[
          148,
          109,
          100,
          198,
          0,
          68,
          205,
          192,
          68,
          20,
          30,
          9,
          171,
          196,
          129,
          211
        ])] = pi5OGCbInjb6.iosInfo!.identifierForVendor!;
      }

      lOGGDfb9Jz8A.addAll(ldkKDxgPnKU);
    }

    return lOGGDfb9Jz8A;
  }

  /// 发送设备信息到服务器的示例
  static Future<void> sendDeviceInfoToServer(txfBFpcrxBn pfolpub8x3k6) async {
    try {
      final lSqlOabVUfKc = buildDevicePayload(pfolpub8x3k6);
      debugPrint('准备发送设备信息: $lSqlOabVUfKc');

      // 这里可以使用Dio或其他HTTP客户端发送到服务器
      // await DioClient.instance.post('/api/device-info', data: payload);
    } catch (e) {
      debugPrint('发送设备信息失败: $e');
    }
  }
}
