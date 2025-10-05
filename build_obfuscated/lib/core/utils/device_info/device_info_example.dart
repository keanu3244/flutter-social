import 'package:flutter/material.dart';
import 'device_info_utils.dart';
import 'device_info_model.dart';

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

/// 设备信息使用示例
class tAdluZOkY9F {
  /// 获取完整设备信息示例
  static Future<void> getAllDeviceInfoExample() async {
    try {
      final tXbEhHSIBUS lH5yziccLWgA = await t18R1jbOQRX.getAllDeviceInfo();
      debugPrint('完整设备信息: $lH5yziccLWgA');
      debugPrint('设备型号: ${lH5yziccLWgA.deviceModel}');
      debugPrint('系统版本: ${lH5yziccLWgA.iosInfo?.systemVersion}');
      debugPrint('应用版本: ${lH5yziccLWgA.appInfo.fullVersion}');
    } catch (e) {
      debugPrint('获取设备信息失败: $e');
    }
  }

  /// 获取设备ID示例
  static Future<void> getDeviceIdExample() async {
    final String lhPyJvh7UyC = await t18R1jbOQRX.getDeviceId();
    debugPrint('设备ID: $lhPyJvh7UyC');
  }

  /// 获取应用信息示例
  static Future<void> getAppInfoExample() async {
    try {
      final t25s2kP3l6z laXwHeMajOM = await t18R1jbOQRX.getAppInfo();
      debugPrint('应用名称: ${laXwHeMajOM.appName}');
      debugPrint('包名: ${laXwHeMajOM.packageName}');
      debugPrint('版本: ${laXwHeMajOM.fullVersion}');
      debugPrint('构建签名: ${laXwHeMajOM.buildSignature}');
      if (laXwHeMajOM.installerStore != null) {
        debugPrint('安装来源: ${laXwHeMajOM.installerStore}');
      }
    } catch (e) {
      debugPrint('获取应用信息失败: $e');
    }
  }

  /// 获取Android设备信息示例
  static Future<void> getAndroidDeviceInfoExample() async {
    try {
      final t9WuOTbTF7Zc? lgB1pmckB4h2 =
          await t18R1jbOQRX.getAndroidDeviceInfo();
      if (lgB1pmckB4h2 != null) {
        debugPrint('Android设备信息: $lgB1pmckB4h2');
        debugPrint('设备型号: ${lgB1pmckB4h2.deviceModel}');
        debugPrint('制造商: ${lgB1pmckB4h2.manufacturer}');
        debugPrint('系统版本: ${lgB1pmckB4h2.fullSystemVersion}');
        debugPrint('SDK版本: ${lgB1pmckB4h2.sdkInt}');
        debugPrint('是否真机: ${lgB1pmckB4h2.isPhysicalDevice}');
      } else {
        debugPrint(_obfStr(<int>[
          38,
          215,
          193,
          253,
          38,
          211,
          122,
          180,
          249,
          51,
          104,
          146
        ], <int>[
          0,
          108,
          207,
          142,
          24,
          207,
          199,
          193,
          169,
          207,
          15,
          150,
          4
        ], <int>[
          109,
          13,
          237,
          201,
          120,
          49,
          13,
          251,
          114,
          167,
          114,
          221,
          51,
          94,
          129,
          182
        ]));
      }
    } catch (e) {
      debugPrint('获取Android设备信息失败: $e');
    }
  }

  /// 获取iOS设备信息示例
  static Future<void> getIOSDeviceInfoExample() async {
    try {
      final twEo7ncUn6tib? leGfMichWiIE = await t18R1jbOQRX.getIOSDeviceInfo();
      if (leGfMichWiIE != null) {
        debugPrint('iOS设备信息: $leGfMichWiIE');
        debugPrint('设备名称: ${leGfMichWiIE.name}');
        debugPrint('设备型号: ${leGfMichWiIE.model}');
        debugPrint('系统版本: ${leGfMichWiIE.fullSystemVersion}');
        debugPrint('本地化型号: ${leGfMichWiIE.localizedModel}');
        debugPrint('是否真机: ${leGfMichWiIE.isPhysicalDevice}');
        debugPrint('机器类型: ${leGfMichWiIE.utsname.machine}');
      } else {
        debugPrint(_obfStr(<int>[
          67,
          186,
          66,
          154,
          76,
          30,
          186,
          207,
          47,
          116,
          253,
          238
        ], <int>[
          172,
          3,
          217,
          79,
          57,
          166,
          17,
          79,
          225
        ], <int>[
          3,
          70,
          128,
          45,
          94,
          243,
          137,
          6,
          42,
          108,
          13,
          223,
          11,
          190,
          130,
          147
        ]));
      }
    } catch (e) {
      debugPrint('获取iOS设备信息失败: $e');
    }
  }
}

/// Flutter Widget 中使用设备信息的示例
class twaE8CbjejUw extends StatefulWidget {
  const twaE8CbjejUw({super.key});

  @override
  State<twaE8CbjejUw> createState() => _t4E1SGTCDDC();
}

class _t4E1SGTCDDC extends State<twaE8CbjejUw> {
  tXbEhHSIBUS? deviceInfo;
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _mbim2ofYzZ8();
  }

  Future<void> _mbim2ofYzZ8() async {
    try {
      setState(() {
        isLoading = true;
        error = null;
      });

      final lEP8JgcupQwo = await t18R1jbOQRX.getAllDeviceInfo();
      setState(() {
        deviceInfo = lEP8JgcupQwo;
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
                          onPressed: _mbim2ofYzZ8, child: const Text('重试')),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _m7vrwbW656Y(_obfStr(<int>[
                        78,
                        171,
                        143,
                        237,
                        69,
                        29,
                        78,
                        226,
                        181,
                        64,
                        176,
                        6
                      ], <int>[
                        119,
                        25,
                        91,
                        221
                      ], <int>[
                        34,
                        27,
                        245,
                        126,
                        136,
                        110,
                        19,
                        152,
                        189,
                        71,
                        197,
                        231,
                        150,
                        209,
                        255,
                        6
                      ])),
                      _mr8F349SKOV(
                          _obfStr(<int>[
                            177,
                            29,
                            56,
                            167,
                            140,
                            97,
                            144,
                            51,
                            214,
                            167,
                            217,
                            141
                          ], <int>[
                            210,
                            69
                          ], <int>[
                            197,
                            252,
                            178,
                            135,
                            38,
                            191,
                            137,
                            136,
                            118,
                            247,
                            173,
                            21,
                            199,
                            183,
                            141,
                            211
                          ]),
                          deviceInfo!.platform),
                      _mr8F349SKOV(
                          _obfStr(<int>[
                            123,
                            78,
                            231,
                            84,
                            164,
                            123,
                            11,
                            148,
                            246,
                            124,
                            220,
                            81
                          ], <int>[
                            109,
                            86,
                            63,
                            147
                          ], <int>[
                            40,
                            91,
                            217,
                            17,
                            198,
                            236,
                            70,
                            242,
                            114,
                            107,
                            206,
                            81,
                            174,
                            73,
                            228,
                            35
                          ]),
                          deviceInfo!.udid),
                      _mr8F349SKOV(
                          _obfStr(<int>[
                            109,
                            16,
                            6,
                            210,
                            6,
                            170,
                            85,
                            208,
                            109,
                            119,
                            160,
                            118
                          ], <int>[
                            47,
                            110,
                            248,
                            131
                          ], <int>[
                            222,
                            107,
                            247,
                            56,
                            238,
                            228,
                            131,
                            145,
                            173,
                            248,
                            163,
                            113,
                            155,
                            195,
                            186,
                            143
                          ]),
                          deviceInfo!.deviceModel),
                      _mr8F349SKOV(
                          _obfStr(<int>[
                            197,
                            93,
                            62,
                            168,
                            194,
                            177,
                            82,
                            31,
                            73,
                            110,
                            190,
                            241
                          ], <int>[
                            235,
                            27,
                            246,
                            196
                          ], <int>[
                            239,
                            26,
                            183,
                            2,
                            191,
                            38,
                            33,
                            206,
                            63,
                            40,
                            255,
                            218,
                            72,
                            167,
                            151,
                            223
                          ]),
                          deviceInfo!.iosInfo?.systemVersion ?? ''),
                      _mr8F349SKOV(
                          _obfStr(<int>[
                            228,
                            202,
                            197,
                            198,
                            173,
                            94,
                            227,
                            226,
                            248,
                            140,
                            6,
                            101
                          ], <int>[
                            35,
                            162,
                            158,
                            94
                          ], <int>[
                            205,
                            51,
                            252,
                            235,
                            121,
                            197,
                            46,
                            33,
                            2,
                            83,
                            59,
                            240,
                            222,
                            202,
                            110,
                            23
                          ]),
                          deviceInfo!.isPhysicalDevice
                              ? _obfStr(<int>[
                                  61,
                                  223,
                                  86,
                                  124,
                                  66,
                                  95,
                                  253,
                                  18,
                                  1,
                                  52,
                                  49,
                                  241
                                ], <int>[
                                  209
                                ], <int>[
                                  154,
                                  106,
                                  229,
                                  71,
                                  234,
                                  114,
                                  236,
                                  226,
                                  174,
                                  95,
                                  73,
                                  230,
                                  244,
                                  33,
                                  247,
                                  143
                                ])
                              : _obfStr(<int>[
                                  81,
                                  137,
                                  34,
                                  151,
                                  227,
                                  76,
                                  250,
                                  168,
                                  118,
                                  155,
                                  158,
                                  125
                                ], <int>[
                                  197
                                ], <int>[
                                  80,
                                  148,
                                  71,
                                  55,
                                  193,
                                  54,
                                  169,
                                  202,
                                  205,
                                  193,
                                  240,
                                  15,
                                  156,
                                  49,
                                  18,
                                  249
                                ])),
                      const SizedBox(height: 20),
                      _m7vrwbW656Y(_obfStr(<int>[
                        11,
                        66,
                        50,
                        172,
                        91,
                        244,
                        46,
                        51,
                        130,
                        172,
                        141,
                        80
                      ], <int>[
                        102,
                        148,
                        171,
                        219
                      ], <int>[
                        162,
                        72,
                        149,
                        1,
                        103,
                        25,
                        62,
                        249,
                        45,
                        148,
                        239,
                        90,
                        132,
                        15,
                        35,
                        52
                      ])),
                      _mr8F349SKOV(
                          _obfStr(<int>[
                            15,
                            127,
                            72,
                            65,
                            198,
                            138,
                            17,
                            133,
                            170,
                            226,
                            235,
                            71
                          ], <int>[
                            26,
                            29,
                            149,
                            218
                          ], <int>[
                            124,
                            47,
                            201,
                            115,
                            113,
                            133,
                            167,
                            158,
                            103,
                            133,
                            179,
                            70,
                            159,
                            19,
                            105,
                            92
                          ]),
                          deviceInfo!.appInfo.appName),
                      _mr8F349SKOV(
                          _obfStr(<int>[
                            221,
                            56,
                            85,
                            246,
                            153,
                            19,
                            167,
                            205,
                            186,
                            208,
                            116,
                            93
                          ], <int>[
                            95,
                            109
                          ], <int>[
                            147,
                            237,
                            229,
                            93,
                            97,
                            249,
                            252,
                            176,
                            239,
                            146,
                            33,
                            124,
                            58,
                            218,
                            168,
                            6
                          ]),
                          deviceInfo!.appInfo.packageName),
                      _mr8F349SKOV(
                          _obfStr(<int>[
                            163,
                            32,
                            17,
                            95,
                            6,
                            173,
                            76,
                            20,
                            96,
                            242,
                            159,
                            96
                          ], <int>[
                            168,
                            245
                          ], <int>[
                            171,
                            189,
                            16,
                            58,
                            64,
                            172,
                            36,
                            199,
                            129,
                            70,
                            124,
                            250,
                            74,
                            111,
                            158,
                            231
                          ]),
                          deviceInfo!.appInfo.fullVersion),
                      _mr8F349SKOV(
                          _obfStr(<int>[
                            59,
                            84,
                            146,
                            185,
                            107,
                            2,
                            226,
                            146,
                            109,
                            93,
                            231,
                            23
                          ], <int>[
                            16,
                            30,
                            7,
                            10
                          ], <int>[
                            22,
                            169,
                            129,
                            50,
                            30,
                            203,
                            67,
                            236,
                            236,
                            37,
                            98,
                            6,
                            148,
                            142,
                            84,
                            188
                          ]),
                          deviceInfo!.appInfo.buildSignature),
                      if (deviceInfo!.appInfo.installerStore != null)
                        _mr8F349SKOV(
                            _obfStr(<int>[
                              105,
                              215,
                              102,
                              93,
                              156,
                              233,
                              201,
                              42,
                              90,
                              216,
                              171,
                              202
                            ], <int>[
                              85,
                              55,
                              43,
                              148
                            ], <int>[
                              234,
                              107,
                              194,
                              63,
                              101,
                              116,
                              27,
                              120,
                              204,
                              187,
                              123,
                              84,
                              236,
                              85,
                              119,
                              191
                            ]),
                            deviceInfo!.appInfo.installerStore!),
                      if (deviceInfo!.androidInfo != null) ...[
                        const SizedBox(height: 20),
                        _m7vrwbW656Y(_obfStr(<int>[
                          255,
                          98,
                          219,
                          37,
                          163,
                          69,
                          63,
                          71,
                          237,
                          248,
                          199,
                          167
                        ], <int>[
                          181,
                          230,
                          158,
                          37,
                          109,
                          223,
                          224,
                          17,
                          136,
                          174,
                          9
                        ], <int>[
                          29,
                          230,
                          97,
                          242,
                          114,
                          64,
                          115,
                          209,
                          32,
                          10,
                          135,
                          26,
                          86,
                          161,
                          125,
                          224
                        ])),
                        _mr8F349SKOV(
                            _obfStr(<int>[
                              15,
                              223,
                              115,
                              185,
                              121,
                              162,
                              251,
                              209,
                              88,
                              16,
                              151,
                              190
                            ], <int>[
                              242,
                              120
                            ], <int>[
                              219,
                              231,
                              184,
                              228,
                              117,
                              210,
                              125,
                              187,
                              167,
                              113,
                              210,
                              117,
                              223,
                              197,
                              140,
                              239
                            ]),
                            deviceInfo!.androidInfo!.brand),
                        _mr8F349SKOV(
                            _obfStr(<int>[
                              110,
                              211,
                              6,
                              98,
                              19,
                              75,
                              214,
                              208,
                              55,
                              82,
                              109,
                              146
                            ], <int>[
                              255,
                              34,
                              250
                            ], <int>[
                              23,
                              172,
                              100,
                              140,
                              5,
                              166,
                              213,
                              82,
                              207,
                              156,
                              28,
                              3,
                              32,
                              36,
                              99,
                              41
                            ]),
                            deviceInfo!.androidInfo!.manufacturer),
                        _mr8F349SKOV(
                            _obfStr(<int>[
                              246,
                              176,
                              41,
                              184,
                              214,
                              217,
                              212,
                              87,
                              110,
                              166,
                              80,
                              75
                            ], <int>[
                              66,
                              177
                            ], <int>[
                              231,
                              134,
                              171,
                              94,
                              252,
                              101,
                              147,
                              123,
                              253,
                              124,
                              23,
                              223,
                              10,
                              196,
                              48,
                              88
                            ]),
                            deviceInfo!.androidInfo!.product),
                        _mr8F349SKOV(
                            _obfStr(<int>[
                              192,
                              125,
                              163,
                              154,
                              28,
                              203,
                              220,
                              31,
                              91,
                              95,
                              49,
                              147
                            ], <int>[
                              87,
                              236
                            ], <int>[
                              167,
                              14,
                              89,
                              200,
                              66,
                              104,
                              217,
                              128,
                              142,
                              224,
                              120,
                              251,
                              253,
                              64,
                              29,
                              26
                            ]),
                            deviceInfo!.androidInfo!.hardware),
                        _mr8F349SKOV(
                            _obfStr(<int>[
                              247,
                              98,
                              36,
                              24,
                              38,
                              130,
                              8,
                              221,
                              14,
                              210,
                              238,
                              222
                            ], <int>[
                              12,
                              131,
                              205,
                              224,
                              36
                            ], <int>[
                              15,
                              13,
                              83,
                              75,
                              240,
                              184,
                              225,
                              90,
                              168,
                              99,
                              132,
                              16,
                              7,
                              32,
                              192,
                              129
                            ]),
                            deviceInfo!.androidInfo!.sdkInt.toString()),
                        _mr8F349SKOV(
                            _obfStr(<int>[
                              139,
                              137,
                              123,
                              255,
                              218,
                              244,
                              212,
                              187,
                              204,
                              4,
                              140,
                              105
                            ], <int>[
                              191,
                              211,
                              147,
                              214,
                              17,
                              243,
                              4,
                              33,
                              5,
                              88
                            ], <int>[
                              34,
                              219,
                              62,
                              172,
                              176,
                              214,
                              73,
                              8,
                              40,
                              79,
                              125,
                              206,
                              31,
                              59,
                              94,
                              3
                            ]),
                            deviceInfo!.androidInfo!.androidId),
                      ],
                      if (deviceInfo!.iosInfo != null) ...[
                        const SizedBox(height: 20),
                        _m7vrwbW656Y(_obfStr(<int>[
                          110,
                          143,
                          138,
                          103,
                          51,
                          110,
                          170,
                          58,
                          44,
                          64,
                          156,
                          73
                        ], <int>[
                          36,
                          103,
                          92,
                          63,
                          8,
                          216,
                          136
                        ], <int>[
                          244,
                          250,
                          124,
                          79,
                          140,
                          122,
                          235,
                          70,
                          64,
                          157,
                          83,
                          137,
                          185,
                          52,
                          192,
                          135
                        ])),
                        _mr8F349SKOV(
                            _obfStr(<int>[
                              154,
                              121,
                              119,
                              107,
                              132,
                              183,
                              152,
                              25,
                              230,
                              119,
                              22,
                              147
                            ], <int>[
                              239,
                              64,
                              197,
                              215
                            ], <int>[
                              157,
                              126,
                              102,
                              107,
                              104,
                              35,
                              100,
                              221,
                              50,
                              45,
                              132,
                              104,
                              226,
                              210,
                              54,
                              40
                            ]),
                            deviceInfo!.iosInfo!.name),
                        _mr8F349SKOV(
                            _obfStr(<int>[
                              236,
                              69,
                              104,
                              111,
                              135,
                              22,
                              37,
                              171,
                              214,
                              39,
                              197,
                              61
                            ], <int>[
                              56,
                              176,
                              246,
                              242,
                              154
                            ], <int>[
                              142,
                              190,
                              7,
                              28,
                              146,
                              31,
                              249,
                              30,
                              172,
                              142,
                              153,
                              98,
                              67,
                              117,
                              148,
                              83
                            ]),
                            deviceInfo!.iosInfo!.localizedModel),
                        _mr8F349SKOV(
                            _obfStr(<int>[
                              250,
                              149,
                              154,
                              192,
                              254,
                              198,
                              230,
                              197,
                              21,
                              16,
                              241,
                              205
                            ], <int>[
                              118,
                              172,
                              200,
                              69
                            ], <int>[
                              85,
                              37,
                              124,
                              75,
                              210,
                              6,
                              117,
                              133,
                              38,
                              23,
                              25,
                              132,
                              42,
                              141,
                              208,
                              253
                            ]),
                            deviceInfo!.iosInfo!.utsname.machine),
                        if (deviceInfo!.iosInfo!.identifierForVendor != null)
                          _mr8F349SKOV(
                              _obfStr(<int>[
                                45,
                                123,
                                128,
                                112,
                                72,
                                227,
                                49,
                                221,
                                230,
                                226,
                                120,
                                186
                              ], <int>[
                                134,
                                192,
                                182,
                                187,
                                149
                              ], <int>[
                                43,
                                227,
                                173,
                                191,
                                175,
                                196,
                                29,
                                247,
                                152,
                                63,
                                250,
                                140,
                                186,
                                45,
                                249,
                                50
                              ]),
                              deviceInfo!.iosInfo!.identifierForVendor!),
                      ],
                      const SizedBox(height: 20),
                      _m7vrwbW656Y(_obfStr(<int>[
                        94,
                        7,
                        236,
                        24,
                        92,
                        106,
                        187,
                        82,
                        65,
                        139,
                        56,
                        210
                      ], <int>[
                        232,
                        149,
                        177,
                        92
                      ], <int>[
                        141,
                        253,
                        28,
                        130,
                        109,
                        20,
                        22,
                        201,
                        145,
                        121,
                        15,
                        33,
                        206,
                        105,
                        14,
                        11
                      ])),
                      _mr8F349SKOV(
                        _obfStr(<int>[
                          191,
                          65,
                          213,
                          219,
                          211,
                          237,
                          184,
                          170,
                          255,
                          249,
                          153,
                          204
                        ], <int>[
                          162,
                          11,
                          209,
                          43
                        ], <int>[
                          190,
                          123,
                          96,
                          128,
                          58,
                          100,
                          40,
                          102,
                          177,
                          59,
                          7,
                          245,
                          3,
                          168,
                          58,
                          143
                        ]),
                        '${deviceInfo!.timestamp.year}-${deviceInfo!.timestamp.month.toString().padLeft(2, _obfStr(<int>[
                                  223,
                                  213,
                                  81,
                                  0,
                                  255,
                                  209,
                                  22,
                                  139,
                                  170,
                                  13,
                                  195,
                                  26
                                ], <int>[
                                  24
                                ], <int>[
                                  149,
                                  202,
                                  176,
                                  62,
                                  26,
                                  239,
                                  96,
                                  235,
                                  172,
                                  56,
                                  190,
                                  59,
                                  80,
                                  243,
                                  24,
                                  226
                                ]))}-${deviceInfo!.timestamp.day.toString().padLeft(2, _obfStr(<int>[225, 45, 87, 33, 120, 133, 70, 104, 103, 132, 208, 140], <int>[233], <int>[131, 200, 57, 183, 12, 150, 3, 250, 199, 193, 240, 38, 106, 15, 131, 160]))} '
                        '${deviceInfo!.timestamp.hour.toString().padLeft(2, _obfStr(<int>[243, 9, 96, 53, 147, 209, 162, 106, 171, 45, 48, 60], <int>[240], <int>[141, 53, 135, 167, 158, 139, 217, 202, 251, 179, 199, 47, 186, 169, 181, 53]))}:${deviceInfo!.timestamp.minute.toString().padLeft(2, _obfStr(<int>[
                                  225,
                                  144,
                                  224,
                                  142,
                                  31,
                                  42,
                                  58,
                                  130,
                                  48,
                                  137,
                                  173,
                                  116
                                ], <int>[
                                  148
                                ], <int>[
                                  127,
                                  109,
                                  236,
                                  92,
                                  235,
                                  141,
                                  62,
                                  226,
                                  164,
                                  117,
                                  8,
                                  80,
                                  116,
                                  76,
                                  223,
                                  169
                                ]))}:${deviceInfo!.timestamp.second.toString().padLeft(2, _obfStr(<int>[234, 107, 193, 192, 5, 132, 67, 166, 242, 240, 145, 128], <int>[12], <int>[11, 116, 122, 144, 41, 146, 66, 38, 248, 195, 205, 78, 140, 191, 221, 33]))}',
                      ),
                    ],
                  ),
                ),
      floatingActionButton: FloatingActionButton(
          onPressed: _mbim2ofYzZ8, child: const Icon(Icons.refresh)),
    );
  }

  Widget _m7vrwbW656Y(String ppjfrx2xZ2T) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        ppjfrx2xZ2T,
        style: const TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
      ),
    );
  }

  Widget _mr8F349SKOV(String pCRE9EbDthpg, String pKuQFEbmKXRe) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$pCRE9EbDthpg:',
              style: const TextStyle(
                  fontWeight: FontWeight.w500, color: Colors.grey),
            ),
          ),
          Expanded(
              child: Text(pKuQFEbmKXRe, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}

/// 在应用启动时收集设备信息的示例
class tqqjutbivUqq {
  static Future<tXbEhHSIBUS?> collectDeviceInfo() async {
    try {
      final lIxEvBb4sLmI = await t18R1jbOQRX.getAllDeviceInfo();

      debugPrint(_obfStr(<int>[
        142,
        67,
        38,
        115,
        42,
        244,
        105,
        50,
        48,
        58,
        102,
        138
      ], <int>[
        242,
        161,
        5,
        220,
        65,
        22,
        27,
        161,
        5
      ], <int>[
        123,
        182,
        41,
        127,
        181,
        169,
        0,
        79,
        95,
        175,
        220,
        213,
        77,
        197,
        20,
        121
      ]));
      debugPrint('- 设备ID: ${lIxEvBb4sLmI.udid}');
      debugPrint('- 设备型号: ${lIxEvBb4sLmI.deviceModel}');
      debugPrint('- 系统版本: ${lIxEvBb4sLmI.iosInfo?.systemVersion}');
      debugPrint('- 应用版本: ${lIxEvBb4sLmI.appInfo.fullVersion}');
      debugPrint('- 是否真机: ${lIxEvBb4sLmI.isPhysicalDevice}');

      return lIxEvBb4sLmI;
    } catch (e) {
      debugPrint('收集设备信息失败: $e');
      return null;
    }
  }

  /// 构建用于发送到服务器的设备信息负载
  static Map<String, dynamic> buildDevicePayload(tXbEhHSIBUS pqDMghcvSvM8) {
    final lEkhjUQv1Gkb = {
      'device_id': pqDMghcvSvM8.udid,
      'platform': pqDMghcvSvM8.platform,
      'device_model': pqDMghcvSvM8.deviceModel,
      'system_version': pqDMghcvSvM8.iosInfo?.systemVersion,
      'is_physical_device': pqDMghcvSvM8.isPhysicalDevice,
      'app_name': pqDMghcvSvM8.appInfo.appName,
      'app_version': pqDMghcvSvM8.appInfo.fullVersion,
      'package_name': pqDMghcvSvM8.appInfo.packageName,
      'timestamp': pqDMghcvSvM8.timestamp.millisecondsSinceEpoch,
    };

    if (pqDMghcvSvM8.androidInfo != null) {
      lEkhjUQv1Gkb.addAll({
        'android_brand': pqDMghcvSvM8.androidInfo!.brand,
        'android_manufacturer': pqDMghcvSvM8.androidInfo!.manufacturer,
        'android_sdk_int': pqDMghcvSvM8.androidInfo!.sdkInt,
        'android_id': pqDMghcvSvM8.androidInfo!.androidId,
      });
    }

    if (pqDMghcvSvM8.iosInfo != null) {
      final l1u8iN029wo = {
        'ios_name': pqDMghcvSvM8.iosInfo!.name,
        'ios_machine': pqDMghcvSvM8.iosInfo!.utsname.machine
      };

      if (pqDMghcvSvM8.iosInfo!.identifierForVendor != null) {
        l1u8iN029wo[_obfStr(<int>[
          206,
          182,
          226,
          12,
          220,
          211,
          233,
          235,
          145,
          68,
          67,
          242
        ], <int>[
          90,
          79,
          186,
          106,
          37,
          97,
          198,
          105,
          98,
          182,
          199,
          160,
          66
        ], <int>[
          104,
          108,
          94,
          64,
          168,
          37,
          215,
          38,
          232,
          163,
          152,
          22,
          57,
          174,
          6,
          250
        ])] = pqDMghcvSvM8.iosInfo!.identifierForVendor!;
      }

      lEkhjUQv1Gkb.addAll(l1u8iN029wo);
    }

    return lEkhjUQv1Gkb;
  }

  /// 发送设备信息到服务器的示例
  static Future<void> sendDeviceInfoToServer(tXbEhHSIBUS ppLuXsclNoEj) async {
    try {
      final lhU2Bdbhnr6U = buildDevicePayload(ppLuXsclNoEj);
      debugPrint('准备发送设备信息: $lhU2Bdbhnr6U');

      // 这里可以使用Dio或其他HTTP客户端发送到服务器
      // await DioClient.instance.post('/api/device-info', data: payload);
    } catch (e) {
      debugPrint('发送设备信息失败: $e');
    }
  }
}
