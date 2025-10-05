import 'package:flutter/material.dart';
import 'device_info_utils.dart';
import 'device_info_model.dart';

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

/// 设备信息使用示例
class tGTmaCX7BBab {
  /// 获取完整设备信息示例
  static Future<void> getAllDeviceInfoExample() async {
    try {
      final tyS7xDCIHyn lMQSPtcFCYqgb = await tCibgebdRx5cb.getAllDeviceInfo();
      debugPrint('完整设备信息: $lMQSPtcFCYqgb');
      debugPrint('设备型号: ${lMQSPtcFCYqgb.deviceModel}');
      debugPrint('系统版本: ${lMQSPtcFCYqgb.iosInfo?.systemVersion}');
      debugPrint('应用版本: ${lMQSPtcFCYqgb.appInfo.fullVersion}');
    } catch (e) {
      debugPrint('获取设备信息失败: $e');
    }
  }

  /// 获取设备ID示例
  static Future<void> getDeviceIdExample() async {
    final String lXTdtCWASri = await tCibgebdRx5cb.getDeviceId();
    debugPrint('设备ID: $lXTdtCWASri');
  }

  /// 获取应用信息示例
  static Future<void> getAppInfoExample() async {
    try {
      final tAyFwv9o0cab lw2JgkbJIOxcb = await tCibgebdRx5cb.getAppInfo();
      debugPrint('应用名称: ${lw2JgkbJIOxcb.appName}');
      debugPrint('包名: ${lw2JgkbJIOxcb.packageName}');
      debugPrint('版本: ${lw2JgkbJIOxcb.fullVersion}');
      debugPrint('构建签名: ${lw2JgkbJIOxcb.buildSignature}');
      if (lw2JgkbJIOxcb.installerStore != null) {
        debugPrint('安装来源: ${lw2JgkbJIOxcb.installerStore}');
      }
    } catch (e) {
      debugPrint('获取应用信息失败: $e');
    }
  }

  /// 获取Android设备信息示例
  static Future<void> getAndroidDeviceInfoExample() async {
    try {
      final t7B6eubE4egkb? lnG8AscNkVjD =
          await tCibgebdRx5cb.getAndroidDeviceInfo();
      if (lnG8AscNkVjD != null) {
        debugPrint('Android设备信息: $lnG8AscNkVjD');
        debugPrint('设备型号: ${lnG8AscNkVjD.deviceModel}');
        debugPrint('制造商: ${lnG8AscNkVjD.manufacturer}');
        debugPrint('系统版本: ${lnG8AscNkVjD.fullSystemVersion}');
        debugPrint('SDK版本: ${lnG8AscNkVjD.sdkInt}');
        debugPrint('是否真机: ${lnG8AscNkVjD.isPhysicalDevice}');
      } else {
        debugPrint(_obfStr(<int>[
          122,
          0,
          126,
          113,
          19,
          155,
          196,
          209,
          73,
          33,
          19,
          235
        ], <int>[
          56,
          113,
          55,
          18,
          138,
          185,
          90,
          121,
          166,
          199,
          117,
          210,
          131
        ], <int>[
          111,
          240,
          5,
          72,
          221,
          8,
          131,
          207,
          107,
          240,
          86,
          226,
          179,
          96,
          78,
          93
        ]));
      }
    } catch (e) {
      debugPrint('获取Android设备信息失败: $e');
    }
  }

  /// 获取iOS设备信息示例
  static Future<void> getIOSDeviceInfoExample() async {
    try {
      final t0ZT5Pbp2KKb? lxFXCXbYNxeu = await tCibgebdRx5cb.getIOSDeviceInfo();
      if (lxFXCXbYNxeu != null) {
        debugPrint('iOS设备信息: $lxFXCXbYNxeu');
        debugPrint('设备名称: ${lxFXCXbYNxeu.name}');
        debugPrint('设备型号: ${lxFXCXbYNxeu.model}');
        debugPrint('系统版本: ${lxFXCXbYNxeu.fullSystemVersion}');
        debugPrint('本地化型号: ${lxFXCXbYNxeu.localizedModel}');
        debugPrint('是否真机: ${lxFXCXbYNxeu.isPhysicalDevice}');
        debugPrint('机器类型: ${lxFXCXbYNxeu.utsname.machine}');
      } else {
        debugPrint(_obfStr(<int>[
          127,
          152,
          208,
          227,
          244,
          124,
          26,
          61,
          162,
          237,
          253,
          110
        ], <int>[
          12,
          160,
          123,
          112,
          140,
          107,
          248,
          8,
          145
        ], <int>[
          182,
          117,
          234,
          181,
          4,
          0,
          245,
          102,
          215,
          10,
          28,
          131,
          183,
          13,
          217,
          91
        ]));
      }
    } catch (e) {
      debugPrint('获取iOS设备信息失败: $e');
    }
  }
}

/// Flutter Widget 中使用设备信息的示例
class t2TxwubrdMLR extends StatefulWidget {
  const t2TxwubrdMLR({super.key});

  @override
  State<t2TxwubrdMLR> createState() => _tyI7BhL3HbS();
}

class _tyI7BhL3HbS extends State<t2TxwubrdMLR> {
  tyS7xDCIHyn? deviceInfo;
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _muF5hpAVb6B();
  }

  Future<void> _muF5hpAVb6B() async {
    try {
      setState(() {
        isLoading = true;
        error = null;
      });

      final lnkdIIbcF0Tm = await tCibgebdRx5cb.getAllDeviceInfo();
      setState(() {
        deviceInfo = lnkdIIbcF0Tm;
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
                          onPressed: _muF5hpAVb6B, child: const Text('重试')),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _mEDKq4JJ9km(_obfStr(<int>[
                        9,
                        246,
                        146,
                        104,
                        148,
                        64,
                        19,
                        3,
                        62,
                        45,
                        200,
                        135
                      ], <int>[
                        209,
                        241,
                        62,
                        101
                      ], <int>[
                        155,
                        237,
                        99,
                        193,
                        227,
                        77,
                        41,
                        52,
                        70,
                        244,
                        50,
                        77,
                        113,
                        52,
                        61,
                        225
                      ])),
                      _muH5kMng4Zcb(
                          _obfStr(<int>[
                            2,
                            105,
                            211,
                            186,
                            44,
                            109,
                            10,
                            249,
                            51,
                            253,
                            9,
                            33
                          ], <int>[
                            144,
                            127
                          ], <int>[
                            162,
                            9,
                            27,
                            74,
                            83,
                            155,
                            192,
                            207,
                            90,
                            194,
                            14,
                            202,
                            47,
                            70,
                            205,
                            194
                          ]),
                          deviceInfo!.platform),
                      _muH5kMng4Zcb(
                          _obfStr(<int>[
                            185,
                            198,
                            238,
                            6,
                            41,
                            3,
                            232,
                            248,
                            74,
                            137,
                            236,
                            196
                          ], <int>[
                            187,
                            62,
                            206,
                            12
                          ], <int>[
                            138,
                            160,
                            252,
                            109,
                            32,
                            117,
                            104,
                            113,
                            46,
                            236,
                            247,
                            32,
                            254,
                            223,
                            223,
                            171
                          ]),
                          deviceInfo!.udid),
                      _muH5kMng4Zcb(
                          _obfStr(<int>[
                            199,
                            229,
                            109,
                            140,
                            227,
                            140,
                            31,
                            218,
                            87,
                            20,
                            95,
                            44
                          ], <int>[
                            105,
                            63,
                            158,
                            132
                          ], <int>[
                            201,
                            102,
                            148,
                            255,
                            212,
                            54,
                            109,
                            129,
                            165,
                            69,
                            85,
                            205,
                            98,
                            86,
                            97,
                            54
                          ]),
                          deviceInfo!.deviceModel),
                      _muH5kMng4Zcb(
                          _obfStr(<int>[
                            177,
                            149,
                            202,
                            42,
                            81,
                            118,
                            94,
                            19,
                            123,
                            43,
                            185,
                            204
                          ], <int>[
                            13,
                            144,
                            140,
                            169
                          ], <int>[
                            192,
                            240,
                            135,
                            28,
                            131,
                            82,
                            172,
                            153,
                            35,
                            7,
                            155,
                            230,
                            149,
                            147,
                            170,
                            233
                          ]),
                          deviceInfo!.iosInfo?.systemVersion ?? ''),
                      _muH5kMng4Zcb(
                          _obfStr(<int>[
                            138,
                            144,
                            108,
                            35,
                            227,
                            245,
                            213,
                            140,
                            80,
                            20,
                            7,
                            19
                          ], <int>[
                            43,
                            58,
                            160,
                            253
                          ], <int>[
                            111,
                            218,
                            203,
                            183,
                            106,
                            95,
                            240,
                            171,
                            52,
                            137,
                            105,
                            122,
                            147,
                            29,
                            117,
                            0
                          ]),
                          deviceInfo!.isPhysicalDevice
                              ? _obfStr(<int>[
                                  96,
                                  142,
                                  98,
                                  232,
                                  118,
                                  170,
                                  33,
                                  146,
                                  185,
                                  135,
                                  99,
                                  186
                                ], <int>[
                                  181
                                ], <int>[
                                  48,
                                  239,
                                  48,
                                  212,
                                  162,
                                  220,
                                  112,
                                  218,
                                  177,
                                  252,
                                  48,
                                  41,
                                  102,
                                  227,
                                  216,
                                  22
                                ])
                              : _obfStr(<int>[
                                  254,
                                  119,
                                  195,
                                  164,
                                  103,
                                  13,
                                  69,
                                  34,
                                  5,
                                  203,
                                  13,
                                  156
                                ], <int>[
                                  120
                                ], <int>[
                                  254,
                                  227,
                                  191,
                                  43,
                                  206,
                                  171,
                                  253,
                                  107,
                                  7,
                                  187,
                                  214,
                                  178,
                                  117,
                                  215,
                                  177,
                                  207
                                ])),
                      const SizedBox(height: 20),
                      _mEDKq4JJ9km(_obfStr(<int>[
                        183,
                        149,
                        218,
                        152,
                        146,
                        198,
                        204,
                        198,
                        246,
                        6,
                        17,
                        63
                      ], <int>[
                        197,
                        226,
                        242,
                        73
                      ], <int>[
                        20,
                        18,
                        243,
                        64,
                        68,
                        197,
                        50,
                        28,
                        254,
                        123,
                        188,
                        113,
                        223,
                        78,
                        43,
                        40
                      ])),
                      _muH5kMng4Zcb(
                          _obfStr(<int>[
                            135,
                            132,
                            2,
                            230,
                            165,
                            182,
                            156,
                            137,
                            88,
                            234,
                            66,
                            58
                          ], <int>[
                            32,
                            120,
                            145,
                            90
                          ], <int>[
                            144,
                            236,
                            16,
                            29,
                            75,
                            4,
                            177,
                            119,
                            146,
                            239,
                            77,
                            182,
                            120,
                            138,
                            171,
                            83
                          ]),
                          deviceInfo!.appInfo.appName),
                      _muH5kMng4Zcb(
                          _obfStr(<int>[
                            250,
                            19,
                            191,
                            197,
                            109,
                            2,
                            54,
                            247,
                            115,
                            146,
                            100,
                            199
                          ], <int>[
                            67,
                            45
                          ], <int>[
                            132,
                            238,
                            121,
                            175,
                            202,
                            89,
                            244,
                            250,
                            24,
                            121,
                            65,
                            198,
                            14,
                            238,
                            202,
                            153
                          ]),
                          deviceInfo!.appInfo.packageName),
                      _muH5kMng4Zcb(
                          _obfStr(<int>[
                            50,
                            132,
                            34,
                            1,
                            156,
                            98,
                            63,
                            24,
                            202,
                            208,
                            75,
                            9
                          ], <int>[
                            254,
                            236
                          ], <int>[
                            241,
                            13,
                            210,
                            34,
                            204,
                            142,
                            30,
                            96,
                            242,
                            156,
                            245,
                            54,
                            218,
                            123,
                            92,
                            5
                          ]),
                          deviceInfo!.appInfo.fullVersion),
                      _muH5kMng4Zcb(
                          _obfStr(<int>[
                            72,
                            105,
                            209,
                            64,
                            192,
                            139,
                            55,
                            146,
                            20,
                            162,
                            109,
                            53
                          ], <int>[
                            195,
                            158,
                            206,
                            5
                          ], <int>[
                            12,
                            31,
                            88,
                            233,
                            200,
                            182,
                            233,
                            100,
                            179,
                            9,
                            150,
                            16,
                            80,
                            27,
                            223,
                            53
                          ]),
                          deviceInfo!.appInfo.buildSignature),
                      if (deviceInfo!.appInfo.installerStore != null)
                        _muH5kMng4Zcb(
                            _obfStr(<int>[
                              16,
                              8,
                              168,
                              118,
                              207,
                              187,
                              39,
                              244,
                              40,
                              52,
                              96,
                              28
                            ], <int>[
                              36,
                              229,
                              13,
                              159
                            ], <int>[
                              195,
                              54,
                              81,
                              73,
                              1,
                              178,
                              47,
                              104,
                              121,
                              219,
                              201,
                              189,
                              178,
                              47,
                              75,
                              81
                            ]),
                            deviceInfo!.appInfo.installerStore!),
                      if (deviceInfo!.androidInfo != null) ...[
                        const SizedBox(height: 20),
                        _mEDKq4JJ9km(_obfStr(<int>[
                          232,
                          30,
                          221,
                          254,
                          104,
                          157,
                          87,
                          220,
                          23,
                          132,
                          224,
                          214
                        ], <int>[
                          240,
                          136,
                          199,
                          162,
                          58,
                          145,
                          114,
                          27,
                          71,
                          97,
                          224
                        ], <int>[
                          208,
                          58,
                          176,
                          196,
                          238,
                          205,
                          1,
                          227,
                          149,
                          127,
                          201,
                          135,
                          28,
                          57,
                          22,
                          72
                        ])),
                        _muH5kMng4Zcb(
                            _obfStr(<int>[
                              24,
                              20,
                              43,
                              165,
                              160,
                              242,
                              17,
                              240,
                              126,
                              212,
                              130,
                              230
                            ], <int>[
                              2,
                              169
                            ], <int>[
                              157,
                              215,
                              244,
                              173,
                              122,
                              209,
                              153,
                              110,
                              224,
                              116,
                              217,
                              212,
                              117,
                              74,
                              201,
                              127
                            ]),
                            deviceInfo!.androidInfo!.brand),
                        _muH5kMng4Zcb(
                            _obfStr(<int>[
                              162,
                              229,
                              239,
                              75,
                              195,
                              150,
                              20,
                              123,
                              14,
                              197,
                              253,
                              240
                            ], <int>[
                              192,
                              216,
                              178
                            ], <int>[
                              70,
                              248,
                              135,
                              142,
                              126,
                              2,
                              137,
                              207,
                              98,
                              108,
                              213,
                              28,
                              232,
                              168,
                              13,
                              130
                            ]),
                            deviceInfo!.androidInfo!.manufacturer),
                        _muH5kMng4Zcb(
                            _obfStr(<int>[
                              89,
                              176,
                              35,
                              147,
                              109,
                              248,
                              46,
                              133,
                              220,
                              33,
                              175,
                              143
                            ], <int>[
                              96,
                              3
                            ], <int>[
                              80,
                              75,
                              38,
                              49,
                              22,
                              96,
                              30,
                              206,
                              239,
                              189,
                              215,
                              26,
                              76,
                              153,
                              243,
                              35
                            ]),
                            deviceInfo!.androidInfo!.product),
                        _muH5kMng4Zcb(
                            _obfStr(<int>[
                              174,
                              51,
                              42,
                              1,
                              140,
                              220,
                              6,
                              160,
                              162,
                              174,
                              137,
                              104
                            ], <int>[
                              247,
                              163
                            ], <int>[
                              92,
                              88,
                              109,
                              180,
                              0,
                              146,
                              19,
                              116,
                              48,
                              135,
                              21,
                              251,
                              119,
                              56,
                              188,
                              11
                            ]),
                            deviceInfo!.androidInfo!.hardware),
                        _muH5kMng4Zcb(
                            _obfStr(<int>[
                              144,
                              237,
                              105,
                              117,
                              254,
                              30,
                              25,
                              111,
                              129,
                              215,
                              65,
                              109
                            ], <int>[
                              62,
                              224,
                              182,
                              230,
                              15
                            ], <int>[
                              52,
                              172,
                              119,
                              32,
                              120,
                              133,
                              0,
                              134,
                              199,
                              143,
                              123,
                              172,
                              207,
                              244,
                              47,
                              222
                            ]),
                            deviceInfo!.androidInfo!.sdkInt.toString()),
                        _muH5kMng4Zcb(
                            _obfStr(<int>[
                              27,
                              195,
                              101,
                              158,
                              39,
                              172,
                              251,
                              190,
                              94,
                              188,
                              203,
                              145
                            ], <int>[
                              234,
                              173,
                              45,
                              150,
                              170,
                              0,
                              55,
                              231,
                              100,
                              94
                            ], <int>[
                              35,
                              170,
                              206,
                              6,
                              60,
                              154,
                              46,
                              223,
                              145,
                              173,
                              45,
                              242,
                              123,
                              253,
                              35,
                              142
                            ]),
                            deviceInfo!.androidInfo!.androidId),
                      ],
                      if (deviceInfo!.iosInfo != null) ...[
                        const SizedBox(height: 20),
                        _mEDKq4JJ9km(_obfStr(<int>[
                          202,
                          212,
                          167,
                          86,
                          220,
                          254,
                          40,
                          125,
                          205,
                          67,
                          125,
                          47
                        ], <int>[
                          189,
                          5,
                          3,
                          135,
                          176,
                          99,
                          219
                        ], <int>[
                          205,
                          40,
                          0,
                          9,
                          247,
                          157,
                          208,
                          100,
                          89,
                          226,
                          87,
                          125,
                          116,
                          166,
                          155,
                          153
                        ])),
                        _muH5kMng4Zcb(
                            _obfStr(<int>[
                              5,
                              190,
                              223,
                              18,
                              227,
                              224,
                              16,
                              83,
                              159,
                              44,
                              224,
                              137
                            ], <int>[
                              64,
                              38,
                              97,
                              72
                            ], <int>[
                              90,
                              116,
                              91,
                              160,
                              11,
                              102,
                              73,
                              74,
                              231,
                              71,
                              193,
                              180,
                              225,
                              165,
                              218,
                              232
                            ]),
                            deviceInfo!.iosInfo!.name),
                        _muH5kMng4Zcb(
                            _obfStr(<int>[
                              177,
                              75,
                              247,
                              218,
                              13,
                              28,
                              247,
                              117,
                              203,
                              165,
                              79,
                              241
                            ], <int>[
                              235,
                              125,
                              70,
                              204,
                              217
                            ], <int>[
                              124,
                              12,
                              123,
                              248,
                              204,
                              199,
                              191,
                              179,
                              44,
                              48,
                              131,
                              94,
                              218,
                              20,
                              45,
                              154
                            ]),
                            deviceInfo!.iosInfo!.localizedModel),
                        _muH5kMng4Zcb(
                            _obfStr(<int>[
                              255,
                              182,
                              62,
                              42,
                              235,
                              186,
                              155,
                              224,
                              236,
                              248,
                              153,
                              137
                            ], <int>[
                              39,
                              18,
                              137,
                              167
                            ], <int>[
                              12,
                              171,
                              105,
                              189,
                              4,
                              113,
                              133,
                              106,
                              13,
                              149,
                              47,
                              219,
                              106,
                              223,
                              24,
                              164
                            ]),
                            deviceInfo!.iosInfo!.utsname.machine),
                        if (deviceInfo!.iosInfo!.identifierForVendor != null)
                          _muH5kMng4Zcb(
                              _obfStr(<int>[
                                132,
                                21,
                                153,
                                15,
                                252,
                                154,
                                87,
                                176,
                                190,
                                104,
                                253,
                                224
                              ], <int>[
                                56,
                                109,
                                57,
                                0,
                                150
                              ], <int>[
                                141,
                                30,
                                19,
                                166,
                                29,
                                11,
                                130,
                                144,
                                30,
                                118,
                                121,
                                121,
                                107,
                                208,
                                52,
                                73
                              ]),
                              deviceInfo!.iosInfo!.identifierForVendor!),
                      ],
                      const SizedBox(height: 20),
                      _mEDKq4JJ9km(_obfStr(<int>[
                        188,
                        153,
                        30,
                        161,
                        252,
                        147,
                        185,
                        213,
                        179,
                        175,
                        242,
                        219
                      ], <int>[
                        223,
                        22,
                        121,
                        48
                      ], <int>[
                        105,
                        92,
                        194,
                        249,
                        90,
                        127,
                        150,
                        102,
                        109,
                        63,
                        200,
                        110,
                        40,
                        210,
                        24,
                        37
                      ])),
                      _muH5kMng4Zcb(
                        _obfStr(<int>[
                          225,
                          171,
                          114,
                          136,
                          83,
                          14,
                          241,
                          128,
                          206,
                          116,
                          164,
                          139
                        ], <int>[
                          138,
                          235,
                          218,
                          156
                        ], <int>[
                          24,
                          12,
                          81,
                          44,
                          3,
                          110,
                          17,
                          63,
                          50,
                          225,
                          213,
                          117,
                          221,
                          91,
                          238,
                          217
                        ]),
                        '${deviceInfo!.timestamp.year}-${deviceInfo!.timestamp.month.toString().padLeft(2, _obfStr(<int>[
                                  105,
                                  216,
                                  191,
                                  52,
                                  197,
                                  233,
                                  37,
                                  20,
                                  0,
                                  119,
                                  99,
                                  57
                                ], <int>[
                                  110
                                ], <int>[
                                  30,
                                  28,
                                  28,
                                  99,
                                  145,
                                  11,
                                  125,
                                  163,
                                  153,
                                  129,
                                  116,
                                  164,
                                  21,
                                  131,
                                  149,
                                  173
                                ]))}-${deviceInfo!.timestamp.day.toString().padLeft(2, _obfStr(<int>[152, 1, 231, 138, 136, 65, 84, 231, 72, 229, 158, 10], <int>[60], <int>[35, 160, 47, 214, 80, 152, 168, 205, 252, 32, 243, 218, 106, 223, 187, 217]))} '
                        '${deviceInfo!.timestamp.hour.toString().padLeft(2, _obfStr(<int>[
                                  142,
                                  79,
                                  88,
                                  90,
                                  33,
                                  163,
                                  246,
                                  72,
                                  136,
                                  27,
                                  76,
                                  24
                                ], <int>[
                                  149
                                ], <int>[
                                  199,
                                  5,
                                  105,
                                  149,
                                  52,
                                  168,
                                  56,
                                  230,
                                  215,
                                  77,
                                  151,
                                  71,
                                  223,
                                  93,
                                  165,
                                  181
                                ]))}:${deviceInfo!.timestamp.minute.toString().padLeft(2, _obfStr(<int>[15, 87, 133, 195, 35, 74, 28, 177, 130, 12, 8, 243], <int>[4], <int>[125, 21, 116, 161, 42, 56, 208, 145, 199, 94, 9, 244, 62, 46, 118, 184]))}:${deviceInfo!.timestamp.second.toString().padLeft(2, _obfStr(<int>[202, 132, 50, 92, 10, 21, 253, 107, 207, 201, 74, 103], <int>[171], <int>[172, 131, 64, 178, 249, 209, 22, 105, 44, 105, 165, 235, 32, 77, 37, 0]))}',
                      ),
                    ],
                  ),
                ),
      floatingActionButton: FloatingActionButton(
          onPressed: _muF5hpAVb6B, child: const Icon(Icons.refresh)),
    );
  }

  Widget _mEDKq4JJ9km(String pfAH3Xp9Wud) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        pfAH3Xp9Wud,
        style: const TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
      ),
    );
  }

  Widget _muH5kMng4Zcb(String pUKCE6b4zqtm, String pAEdb4blzyogb) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$pUKCE6b4zqtm:',
              style: const TextStyle(
                  fontWeight: FontWeight.w500, color: Colors.grey),
            ),
          ),
          Expanded(
              child: Text(pAEdb4blzyogb, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}

/// 在应用启动时收集设备信息的示例
class tmAzFFbo1Ijdb {
  static Future<tyS7xDCIHyn?> collectDeviceInfo() async {
    try {
      final lXW2j7b02BVY = await tCibgebdRx5cb.getAllDeviceInfo();

      debugPrint(_obfStr(<int>[
        217,
        84,
        193,
        79,
        48,
        177,
        150,
        196,
        14,
        101,
        168,
        106
      ], <int>[
        179,
        200,
        48,
        30,
        100,
        68,
        21,
        93,
        165
      ], <int>[
        53,
        31,
        85,
        213,
        113,
        231,
        43,
        56,
        219,
        47,
        132,
        94,
        156,
        34,
        153,
        198
      ]));
      debugPrint('- 设备ID: ${lXW2j7b02BVY.udid}');
      debugPrint('- 设备型号: ${lXW2j7b02BVY.deviceModel}');
      debugPrint('- 系统版本: ${lXW2j7b02BVY.iosInfo?.systemVersion}');
      debugPrint('- 应用版本: ${lXW2j7b02BVY.appInfo.fullVersion}');
      debugPrint('- 是否真机: ${lXW2j7b02BVY.isPhysicalDevice}');

      return lXW2j7b02BVY;
    } catch (e) {
      debugPrint('收集设备信息失败: $e');
      return null;
    }
  }

  /// 构建用于发送到服务器的设备信息负载
  static Map<String, dynamic> buildDevicePayload(tyS7xDCIHyn ps3hX1bhX0CM) {
    final lZvWYdbPR3SV = {
      'device_id': ps3hX1bhX0CM.udid,
      'platform': ps3hX1bhX0CM.platform,
      'device_model': ps3hX1bhX0CM.deviceModel,
      'system_version': ps3hX1bhX0CM.iosInfo?.systemVersion,
      'is_physical_device': ps3hX1bhX0CM.isPhysicalDevice,
      'app_name': ps3hX1bhX0CM.appInfo.appName,
      'app_version': ps3hX1bhX0CM.appInfo.fullVersion,
      'package_name': ps3hX1bhX0CM.appInfo.packageName,
      'timestamp': ps3hX1bhX0CM.timestamp.millisecondsSinceEpoch,
    };

    if (ps3hX1bhX0CM.androidInfo != null) {
      lZvWYdbPR3SV.addAll({
        'android_brand': ps3hX1bhX0CM.androidInfo!.brand,
        'android_manufacturer': ps3hX1bhX0CM.androidInfo!.manufacturer,
        'android_sdk_int': ps3hX1bhX0CM.androidInfo!.sdkInt,
        'android_id': ps3hX1bhX0CM.androidInfo!.androidId,
      });
    }

    if (ps3hX1bhX0CM.iosInfo != null) {
      final lQT7pjGMtE1 = {
        'ios_name': ps3hX1bhX0CM.iosInfo!.name,
        'ios_machine': ps3hX1bhX0CM.iosInfo!.utsname.machine
      };

      if (ps3hX1bhX0CM.iosInfo!.identifierForVendor != null) {
        lQT7pjGMtE1[_obfStr(<int>[
          206,
          150,
          211,
          136,
          206,
          107,
          1,
          99,
          17,
          68,
          42,
          184
        ], <int>[
          106,
          237,
          73,
          226,
          232,
          5,
          121,
          76,
          176,
          98,
          222,
          65,
          170
        ], <int>[
          248,
          184,
          79,
          136,
          252,
          254,
          84,
          199,
          203,
          251,
          106,
          57,
          3,
          62,
          204,
          44
        ])] = ps3hX1bhX0CM.iosInfo!.identifierForVendor!;
      }

      lZvWYdbPR3SV.addAll(lQT7pjGMtE1);
    }

    return lZvWYdbPR3SV;
  }

  /// 发送设备信息到服务器的示例
  static Future<void> sendDeviceInfoToServer(tyS7xDCIHyn pofL9KbqBVOgb) async {
    try {
      final lsaRPLE8Oid = buildDevicePayload(pofL9KbqBVOgb);
      debugPrint('准备发送设备信息: $lsaRPLE8Oid');

      // 这里可以使用Dio或其他HTTP客户端发送到服务器
      // await DioClient.instance.post('/api/device-info', data: payload);
    } catch (e) {
      debugPrint('发送设备信息失败: $e');
    }
  }
}
