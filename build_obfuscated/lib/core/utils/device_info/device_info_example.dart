import 'package:flutter/material.dart';
import 'device_info_utils.dart';
import 'device_info_model.dart';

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

/// 设备信息使用示例
class tfqg8fbVk0ofb {
  /// 获取完整设备信息示例
  static Future<void> getAllDeviceInfoExample() async {
    try {
      final tgQPEKCmtVv lJs5ehcSc7Fy = await t68WxKk1z3K.getAllDeviceInfo();
      debugPrint('完整设备信息: $lJs5ehcSc7Fy');
      debugPrint('设备型号: ${lJs5ehcSc7Fy.deviceModel}');
      debugPrint('系统版本: ${lJs5ehcSc7Fy.iosInfo?.systemVersion}');
      debugPrint('应用版本: ${lJs5ehcSc7Fy.appInfo.fullVersion}');
    } catch (e) {
      debugPrint('获取设备信息失败: $e');
    }
  }

  /// 获取设备ID示例
  static Future<void> getDeviceIdExample() async {
    final String lDAKE9dGKFib = await t68WxKk1z3K.getDeviceId();
    debugPrint('设备ID: $lDAKE9dGKFib');
  }

  /// 获取应用信息示例
  static Future<void> getAppInfoExample() async {
    try {
      final t2UcpAOB0Cfb lDPAx0MyAG9 = await t68WxKk1z3K.getAppInfo();
      debugPrint('应用名称: ${lDPAx0MyAG9.appName}');
      debugPrint('包名: ${lDPAx0MyAG9.packageName}');
      debugPrint('版本: ${lDPAx0MyAG9.fullVersion}');
      debugPrint('构建签名: ${lDPAx0MyAG9.buildSignature}');
      if (lDPAx0MyAG9.installerStore != null) {
        debugPrint('安装来源: ${lDPAx0MyAG9.installerStore}');
      }
    } catch (e) {
      debugPrint('获取应用信息失败: $e');
    }
  }

  /// 获取Android设备信息示例
  static Future<void> getAndroidDeviceInfoExample() async {
    try {
      final tm2S2sbUwwaG? liL9y0bCZTes =
          await t68WxKk1z3K.getAndroidDeviceInfo();
      if (liL9y0bCZTes != null) {
        debugPrint('Android设备信息: $liL9y0bCZTes');
        debugPrint('设备型号: ${liL9y0bCZTes.deviceModel}');
        debugPrint('制造商: ${liL9y0bCZTes.manufacturer}');
        debugPrint('系统版本: ${liL9y0bCZTes.fullSystemVersion}');
        debugPrint('SDK版本: ${liL9y0bCZTes.sdkInt}');
        debugPrint('是否真机: ${liL9y0bCZTes.isPhysicalDevice}');
      } else {
        debugPrint(_obfStr(<int>[
          184,
          162,
          10,
          148,
          39,
          242,
          27,
          107,
          59,
          115,
          39,
          86
        ], <int>[
          155,
          133,
          213,
          107,
          212,
          12,
          100,
          221,
          159,
          169,
          237,
          155,
          211
        ], <int>[
          66,
          141,
          238,
          28,
          193,
          197,
          88,
          29,
          152,
          104,
          160,
          199,
          213,
          238,
          52,
          187
        ]));
      }
    } catch (e) {
      debugPrint('获取Android设备信息失败: $e');
    }
  }

  /// 获取iOS设备信息示例
  static Future<void> getIOSDeviceInfoExample() async {
    try {
      final tOeynccFs95hb? lfkbYObHaQQR = await t68WxKk1z3K.getIOSDeviceInfo();
      if (lfkbYObHaQQR != null) {
        debugPrint('iOS设备信息: $lfkbYObHaQQR');
        debugPrint('设备名称: ${lfkbYObHaQQR.name}');
        debugPrint('设备型号: ${lfkbYObHaQQR.model}');
        debugPrint('系统版本: ${lfkbYObHaQQR.fullSystemVersion}');
        debugPrint('本地化型号: ${lfkbYObHaQQR.localizedModel}');
        debugPrint('是否真机: ${lfkbYObHaQQR.isPhysicalDevice}');
        debugPrint('机器类型: ${lfkbYObHaQQR.utsname.machine}');
      } else {
        debugPrint(_obfStr(<int>[
          178,
          224,
          36,
          92,
          6,
          157,
          62,
          108,
          45,
          135,
          94,
          207
        ], <int>[
          141,
          57,
          138,
          18,
          226,
          221,
          216,
          132,
          64
        ], <int>[
          119,
          91,
          186,
          185,
          205,
          233,
          128,
          242,
          224,
          93,
          180,
          195,
          113,
          13,
          79,
          51
        ]));
      }
    } catch (e) {
      debugPrint('获取iOS设备信息失败: $e');
    }
  }
}

/// Flutter Widget 中使用设备信息的示例
class tYHqcJb89jPC extends StatefulWidget {
  const tYHqcJb89jPC({super.key});

  @override
  State<tYHqcJb89jPC> createState() => _tAN3Uibo8Aft();
}

class _tAN3Uibo8Aft extends State<tYHqcJb89jPC> {
  tgQPEKCmtVv? deviceInfo;
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _mLtdb0yy9zS();
  }

  Future<void> _mLtdb0yy9zS() async {
    try {
      setState(() {
        isLoading = true;
        error = null;
      });

      final l82OsUbfIouj = await t68WxKk1z3K.getAllDeviceInfo();
      setState(() {
        deviceInfo = l82OsUbfIouj;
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
                          onPressed: _mLtdb0yy9zS, child: const Text('重试')),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _mDkzwDzEhRs(_obfStr(<int>[
                        33,
                        222,
                        243,
                        68,
                        107,
                        109,
                        237,
                        130,
                        200,
                        198,
                        34,
                        119
                      ], <int>[
                        56,
                        233,
                        24,
                        124
                      ], <int>[
                        239,
                        43,
                        254,
                        157,
                        191,
                        87,
                        96,
                        222,
                        233,
                        223,
                        75,
                        234,
                        216,
                        198,
                        208,
                        227
                      ])),
                      _mLL8ELhAaRab(
                          _obfStr(<int>[
                            161,
                            238,
                            58,
                            173,
                            228,
                            255,
                            97,
                            231,
                            224,
                            25,
                            98,
                            224
                          ], <int>[
                            227,
                            186
                          ], <int>[
                            150,
                            142,
                            152,
                            42,
                            74,
                            224,
                            59,
                            195,
                            189,
                            162,
                            150,
                            133,
                            185,
                            105,
                            221,
                            122
                          ]),
                          deviceInfo!.platform),
                      _mLL8ELhAaRab(
                          _obfStr(<int>[
                            213,
                            86,
                            38,
                            47,
                            65,
                            30,
                            18,
                            74,
                            157,
                            147,
                            114,
                            240
                          ], <int>[
                            174,
                            229,
                            141,
                            196
                          ], <int>[
                            80,
                            130,
                            35,
                            237,
                            226,
                            228,
                            113,
                            78,
                            35,
                            67,
                            206,
                            21,
                            201,
                            135,
                            246,
                            115
                          ]),
                          deviceInfo!.udid),
                      _mLL8ELhAaRab(
                          _obfStr(<int>[
                            105,
                            10,
                            162,
                            200,
                            153,
                            184,
                            133,
                            153,
                            150,
                            23,
                            110,
                            95
                          ], <int>[
                            44,
                            159,
                            174,
                            59
                          ], <int>[
                            31,
                            210,
                            77,
                            115,
                            254,
                            38,
                            216,
                            61,
                            126,
                            66,
                            140,
                            70,
                            89,
                            211,
                            198,
                            167
                          ]),
                          deviceInfo!.deviceModel),
                      _mLL8ELhAaRab(
                          _obfStr(<int>[
                            188,
                            115,
                            160,
                            43,
                            44,
                            37,
                            161,
                            111,
                            191,
                            233,
                            73,
                            126
                          ], <int>[
                            153,
                            43,
                            253,
                            13
                          ], <int>[
                            105,
                            77,
                            177,
                            108,
                            74,
                            87,
                            196,
                            3,
                            87,
                            221,
                            207,
                            79,
                            20,
                            145,
                            148,
                            135
                          ]),
                          deviceInfo!.iosInfo?.systemVersion ?? ''),
                      _mLL8ELhAaRab(
                          _obfStr(<int>[
                            138,
                            9,
                            177,
                            209,
                            14,
                            175,
                            190,
                            70,
                            29,
                            154,
                            203,
                            40
                          ], <int>[
                            171,
                            220,
                            211,
                            221
                          ], <int>[
                            244,
                            43,
                            148,
                            56,
                            62,
                            235,
                            153,
                            250,
                            51,
                            105,
                            140,
                            145,
                            62,
                            58,
                            22,
                            195
                          ]),
                          deviceInfo!.isPhysicalDevice
                              ? _obfStr(<int>[
                                  124,
                                  243,
                                  147,
                                  73,
                                  10,
                                  48,
                                  88,
                                  139,
                                  248,
                                  161,
                                  69,
                                  12
                                ], <int>[
                                  235
                                ], <int>[
                                  64,
                                  148,
                                  97,
                                  51,
                                  231,
                                  147,
                                  22,
                                  107,
                                  27,
                                  145,
                                  111,
                                  174,
                                  47,
                                  59,
                                  175,
                                  161
                                ])
                              : _obfStr(<int>[
                                  24,
                                  172,
                                  45,
                                  155,
                                  101,
                                  169,
                                  163,
                                  14,
                                  122,
                                  247,
                                  51,
                                  203
                                ], <int>[
                                  187
                                ], <int>[
                                  109,
                                  73,
                                  74,
                                  81,
                                  62,
                                  215,
                                  166,
                                  186,
                                  140,
                                  242,
                                  247,
                                  130,
                                  67,
                                  213,
                                  18,
                                  2
                                ])),
                      const SizedBox(height: 20),
                      _mDkzwDzEhRs(_obfStr(<int>[
                        52,
                        209,
                        218,
                        187,
                        181,
                        176,
                        200,
                        46,
                        93,
                        56,
                        18,
                        253
                      ], <int>[
                        27,
                        224,
                        53,
                        93
                      ], <int>[
                        58,
                        181,
                        227,
                        48,
                        62,
                        202,
                        123,
                        240,
                        187,
                        67,
                        29,
                        26,
                        47,
                        93,
                        167,
                        199
                      ])),
                      _mLL8ELhAaRab(
                          _obfStr(<int>[
                            93,
                            141,
                            220,
                            237,
                            125,
                            166,
                            123,
                            18,
                            204,
                            6,
                            182,
                            228
                          ], <int>[
                            172,
                            251,
                            151,
                            205
                          ], <int>[
                            40,
                            60,
                            1,
                            22,
                            187,
                            43,
                            67,
                            150,
                            144,
                            242,
                            189,
                            119,
                            156,
                            74,
                            141,
                            95
                          ]),
                          deviceInfo!.appInfo.appName),
                      _mLL8ELhAaRab(
                          _obfStr(<int>[
                            37,
                            104,
                            85,
                            184,
                            1,
                            62,
                            103,
                            81,
                            188,
                            83,
                            163,
                            45
                          ], <int>[
                            207,
                            223
                          ], <int>[
                            99,
                            23,
                            159,
                            121,
                            165,
                            95,
                            87,
                            249,
                            200,
                            29,
                            141,
                            186,
                            101,
                            57,
                            9,
                            214
                          ]),
                          deviceInfo!.appInfo.packageName),
                      _mLL8ELhAaRab(
                          _obfStr(<int>[
                            3,
                            251,
                            220,
                            30,
                            56,
                            64,
                            242,
                            135,
                            211,
                            167,
                            233,
                            16
                          ], <int>[
                            214,
                            242
                          ], <int>[
                            238,
                            123,
                            215,
                            70,
                            203,
                            209,
                            255,
                            180,
                            31,
                            28,
                            207,
                            235,
                            168,
                            238,
                            23,
                            49
                          ]),
                          deviceInfo!.appInfo.fullVersion),
                      _mLL8ELhAaRab(
                          _obfStr(<int>[
                            18,
                            31,
                            65,
                            134,
                            223,
                            185,
                            86,
                            141,
                            152,
                            145,
                            118,
                            41
                          ], <int>[
                            221,
                            65,
                            160,
                            234
                          ], <int>[
                            223,
                            218,
                            7,
                            69,
                            212,
                            69,
                            204,
                            180,
                            134,
                            16,
                            99,
                            235,
                            29,
                            48,
                            34,
                            83
                          ]),
                          deviceInfo!.appInfo.buildSignature),
                      if (deviceInfo!.appInfo.installerStore != null)
                        _mLL8ELhAaRab(
                            _obfStr(<int>[
                              182,
                              216,
                              11,
                              187,
                              103,
                              251,
                              255,
                              62,
                              210,
                              134,
                              137,
                              250
                            ], <int>[
                              88,
                              200,
                              230,
                              122
                            ], <int>[
                              105,
                              24,
                              141,
                              123,
                              213,
                              197,
                              78,
                              74,
                              106,
                              238,
                              203,
                              13,
                              100,
                              197,
                              0,
                              111
                            ]),
                            deviceInfo!.appInfo.installerStore!),
                      if (deviceInfo!.androidInfo != null) ...[
                        const SizedBox(height: 20),
                        _mDkzwDzEhRs(_obfStr(<int>[
                          49,
                          14,
                          188,
                          22,
                          190,
                          7,
                          99,
                          207,
                          26,
                          203,
                          87,
                          89
                        ], <int>[
                          175,
                          95,
                          155,
                          178,
                          23,
                          63,
                          20,
                          66,
                          124,
                          62,
                          110
                        ], <int>[
                          241,
                          184,
                          194,
                          222,
                          166,
                          85,
                          12,
                          252,
                          132,
                          188,
                          191,
                          170,
                          111,
                          216,
                          145,
                          19
                        ])),
                        _mLL8ELhAaRab(
                            _obfStr(<int>[
                              172,
                              131,
                              2,
                              128,
                              237,
                              231,
                              231,
                              38,
                              76,
                              137,
                              4,
                              38
                            ], <int>[
                              231,
                              66
                            ], <int>[
                              153,
                              37,
                              97,
                              9,
                              53,
                              5,
                              63,
                              180,
                              203,
                              0,
                              185,
                              41,
                              159,
                              57,
                              196,
                              138
                            ]),
                            deviceInfo!.androidInfo!.brand),
                        _mLL8ELhAaRab(
                            _obfStr(<int>[
                              16,
                              63,
                              156,
                              55,
                              27,
                              16,
                              215,
                              217,
                              189,
                              48,
                              250,
                              62
                            ], <int>[
                              135,
                              78,
                              39
                            ], <int>[
                              187,
                              155,
                              171,
                              31,
                              115,
                              93,
                              243,
                              9,
                              255,
                              179,
                              16,
                              134,
                              178,
                              127,
                              240,
                              72
                            ]),
                            deviceInfo!.androidInfo!.manufacturer),
                        _mLL8ELhAaRab(
                            _obfStr(<int>[
                              250,
                              7,
                              9,
                              210,
                              139,
                              74,
                              117,
                              89,
                              196,
                              232,
                              196,
                              155
                            ], <int>[
                              101,
                              231
                            ], <int>[
                              101,
                              210,
                              159,
                              167,
                              73,
                              172,
                              195,
                              225,
                              45,
                              74,
                              45,
                              62,
                              201,
                              83,
                              40,
                              187
                            ]),
                            deviceInfo!.androidInfo!.product),
                        _mLL8ELhAaRab(
                            _obfStr(<int>[
                              159,
                              29,
                              8,
                              31,
                              229,
                              102,
                              180,
                              102,
                              87,
                              112,
                              45,
                              220
                            ], <int>[
                              207,
                              39
                            ], <int>[
                              44,
                              181,
                              198,
                              224,
                              68,
                              53,
                              170,
                              47,
                              232,
                              184,
                              97,
                              47,
                              172,
                              16,
                              236,
                              159
                            ]),
                            deviceInfo!.androidInfo!.hardware),
                        _mLL8ELhAaRab(
                            _obfStr(<int>[
                              103,
                              212,
                              65,
                              62,
                              119,
                              131,
                              72,
                              166,
                              231,
                              138,
                              242,
                              82
                            ], <int>[
                              160,
                              26,
                              59,
                              243,
                              58
                            ], <int>[
                              72,
                              183,
                              235,
                              211,
                              201,
                              145,
                              4,
                              64,
                              105,
                              91,
                              172,
                              246,
                              10,
                              141,
                              96,
                              228
                            ]),
                            deviceInfo!.androidInfo!.sdkInt.toString()),
                        _mLL8ELhAaRab(
                            _obfStr(<int>[
                              91,
                              185,
                              4,
                              150,
                              165,
                              60,
                              65,
                              86,
                              28,
                              128,
                              62,
                              66
                            ], <int>[
                              58,
                              3,
                              9,
                              205,
                              29,
                              124,
                              12,
                              154,
                              146,
                              112
                            ], <int>[
                              149,
                              94,
                              195,
                              251,
                              38,
                              145,
                              59,
                              61,
                              46,
                              134,
                              185,
                              185,
                              211,
                              174,
                              42,
                              201
                            ]),
                            deviceInfo!.androidInfo!.androidId),
                      ],
                      if (deviceInfo!.iosInfo != null) ...[
                        const SizedBox(height: 20),
                        _mDkzwDzEhRs(_obfStr(<int>[
                          193,
                          219,
                          154,
                          14,
                          115,
                          154,
                          196,
                          123,
                          250,
                          104,
                          151,
                          40
                        ], <int>[
                          79,
                          187,
                          195,
                          175,
                          71,
                          168,
                          204
                        ], <int>[
                          19,
                          252,
                          200,
                          161,
                          164,
                          39,
                          26,
                          124,
                          192,
                          130,
                          182,
                          181,
                          20,
                          48,
                          166,
                          36
                        ])),
                        _mLL8ELhAaRab(
                            _obfStr(<int>[
                              92,
                              60,
                              234,
                              108,
                              147,
                              95,
                              46,
                              114,
                              183,
                              48,
                              36,
                              4
                            ], <int>[
                              152,
                              228,
                              236,
                              95
                            ], <int>[
                              14,
                              95,
                              73,
                              86,
                              225,
                              50,
                              127,
                              149,
                              156,
                              136,
                              4,
                              28,
                              156,
                              228,
                              4,
                              146
                            ]),
                            deviceInfo!.iosInfo!.name),
                        _mLL8ELhAaRab(
                            _obfStr(<int>[
                              142,
                              45,
                              43,
                              180,
                              92,
                              177,
                              43,
                              34,
                              20,
                              35,
                              178,
                              206
                            ], <int>[
                              76,
                              110,
                              150,
                              136,
                              6
                            ], <int>[
                              157,
                              174,
                              168,
                              245,
                              225,
                              80,
                              141,
                              207,
                              104,
                              48,
                              104,
                              233,
                              248,
                              166,
                              190,
                              19
                            ]),
                            deviceInfo!.iosInfo!.localizedModel),
                        _mLL8ELhAaRab(
                            _obfStr(<int>[
                              214,
                              4,
                              165,
                              7,
                              48,
                              85,
                              153,
                              62,
                              206,
                              98,
                              173,
                              119
                            ], <int>[
                              221,
                              70,
                              102,
                              4
                            ], <int>[
                              235,
                              191,
                              59,
                              27,
                              178,
                              22,
                              92,
                              224,
                              168,
                              41,
                              102,
                              191,
                              222,
                              20,
                              14,
                              4
                            ]),
                            deviceInfo!.iosInfo!.utsname.machine),
                        if (deviceInfo!.iosInfo!.identifierForVendor != null)
                          _mLL8ELhAaRab(
                              _obfStr(<int>[
                                116,
                                178,
                                194,
                                134,
                                72,
                                200,
                                82,
                                56,
                                97,
                                153,
                                117,
                                0
                              ], <int>[
                                30,
                                187,
                                102,
                                35,
                                201
                              ], <int>[
                                114,
                                139,
                                215,
                                52,
                                246,
                                109,
                                174,
                                178,
                                241,
                                81,
                                215,
                                237,
                                159,
                                150,
                                40,
                                100
                              ]),
                              deviceInfo!.iosInfo!.identifierForVendor!),
                      ],
                      const SizedBox(height: 20),
                      _mDkzwDzEhRs(_obfStr(<int>[
                        9,
                        251,
                        117,
                        187,
                        230,
                        225,
                        95,
                        251,
                        78,
                        107,
                        28,
                        76
                      ], <int>[
                        120,
                        67,
                        202,
                        191
                      ], <int>[
                        163,
                        254,
                        137,
                        9,
                        158,
                        24,
                        227,
                        223,
                        190,
                        86,
                        81,
                        86,
                        100,
                        5,
                        40,
                        45
                      ])),
                      _mLL8ELhAaRab(
                        _obfStr(<int>[
                          182,
                          98,
                          127,
                          4,
                          181,
                          90,
                          247,
                          2,
                          124,
                          133,
                          141,
                          145
                        ], <int>[
                          223,
                          69,
                          200,
                          243
                        ], <int>[
                          98,
                          16,
                          90,
                          78,
                          125,
                          253,
                          11,
                          164,
                          83,
                          218,
                          212,
                          143,
                          80,
                          182,
                          144,
                          215
                        ]),
                        '${deviceInfo!.timestamp.year}-${deviceInfo!.timestamp.month.toString().padLeft(2, _obfStr(<int>[
                                  117,
                                  232,
                                  0,
                                  212,
                                  95,
                                  114,
                                  19,
                                  235,
                                  81,
                                  84,
                                  11,
                                  168
                                ], <int>[
                                  122
                                ], <int>[
                                  223,
                                  222,
                                  122,
                                  6,
                                  146,
                                  175,
                                  5,
                                  5,
                                  227,
                                  111,
                                  219,
                                  140,
                                  137,
                                  225,
                                  246,
                                  105
                                ]))}-${deviceInfo!.timestamp.day.toString().padLeft(2, _obfStr(<int>[176, 103, 118, 19, 20, 209, 1, 249, 174, 153, 141, 137], <int>[152], <int>[76, 102, 144, 123, 249, 244, 46, 173, 11, 141, 99, 6, 114, 10, 188, 240]))} '
                        '${deviceInfo!.timestamp.hour.toString().padLeft(2, _obfStr(<int>[81, 107, 180, 208, 19, 55, 195, 106, 58, 229, 68, 129], <int>[64], <int>[162, 116, 229, 73, 218, 133, 65, 101, 151, 33, 96, 33, 211, 196, 3, 40]))}:${deviceInfo!.timestamp.minute.toString().padLeft(2, _obfStr(<int>[
                                  32,
                                  51,
                                  42,
                                  87,
                                  148,
                                  148,
                                  233,
                                  71,
                                  209,
                                  144,
                                  206,
                                  209
                                ], <int>[
                                  192
                                ], <int>[
                                  31,
                                  113,
                                  105,
                                  73,
                                  194,
                                  97,
                                  177,
                                  82,
                                  211,
                                  204,
                                  225,
                                  37,
                                  12,
                                  16,
                                  186,
                                  145
                                ]))}:${deviceInfo!.timestamp.second.toString().padLeft(2, _obfStr(<int>[178, 212, 92, 141, 236, 34, 111, 200, 223, 69, 21, 28], <int>[135], <int>[233, 159, 59, 155, 27, 135, 246, 239, 89, 8, 127, 146, 182, 55, 121, 221]))}',
                      ),
                    ],
                  ),
                ),
      floatingActionButton: FloatingActionButton(
          onPressed: _mLtdb0yy9zS, child: const Icon(Icons.refresh)),
    );
  }

  Widget _mDkzwDzEhRs(String pAdf5hbYBJ9F) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        pAdf5hbYBJ9F,
        style: const TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
      ),
    );
  }

  Widget _mLL8ELhAaRab(String pprU6dcqqeBD, String p8582ocTDIzK) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$pprU6dcqqeBD:',
              style: const TextStyle(
                  fontWeight: FontWeight.w500, color: Colors.grey),
            ),
          ),
          Expanded(
              child: Text(p8582ocTDIzK, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}

/// 在应用启动时收集设备信息的示例
class t191WvbhSzmp {
  static Future<tgQPEKCmtVv?> collectDeviceInfo() async {
    try {
      final lWcV7oclC6qO = await t68WxKk1z3K.getAllDeviceInfo();

      debugPrint(_obfStr(<int>[
        136,
        242,
        200,
        73,
        125,
        220,
        237,
        44,
        186,
        114,
        207,
        212
      ], <int>[
        79,
        237,
        5,
        199,
        116,
        181,
        177,
        148,
        235
      ], <int>[
        186,
        71,
        116,
        138,
        193,
        128,
        247,
        212,
        103,
        208,
        89,
        161,
        122,
        214,
        161,
        120
      ]));
      debugPrint('- 设备ID: ${lWcV7oclC6qO.udid}');
      debugPrint('- 设备型号: ${lWcV7oclC6qO.deviceModel}');
      debugPrint('- 系统版本: ${lWcV7oclC6qO.iosInfo?.systemVersion}');
      debugPrint('- 应用版本: ${lWcV7oclC6qO.appInfo.fullVersion}');
      debugPrint('- 是否真机: ${lWcV7oclC6qO.isPhysicalDevice}');

      return lWcV7oclC6qO;
    } catch (e) {
      debugPrint('收集设备信息失败: $e');
      return null;
    }
  }

  /// 构建用于发送到服务器的设备信息负载
  static Map<String, dynamic> buildDevicePayload(tgQPEKCmtVv pJ6AZsczDZV5) {
    final lq5oPgbQR3fN = {
      'device_id': pJ6AZsczDZV5.udid,
      'platform': pJ6AZsczDZV5.platform,
      'device_model': pJ6AZsczDZV5.deviceModel,
      'system_version': pJ6AZsczDZV5.iosInfo?.systemVersion,
      'is_physical_device': pJ6AZsczDZV5.isPhysicalDevice,
      'app_name': pJ6AZsczDZV5.appInfo.appName,
      'app_version': pJ6AZsczDZV5.appInfo.fullVersion,
      'package_name': pJ6AZsczDZV5.appInfo.packageName,
      'timestamp': pJ6AZsczDZV5.timestamp.millisecondsSinceEpoch,
    };

    if (pJ6AZsczDZV5.androidInfo != null) {
      lq5oPgbQR3fN.addAll({
        'android_brand': pJ6AZsczDZV5.androidInfo!.brand,
        'android_manufacturer': pJ6AZsczDZV5.androidInfo!.manufacturer,
        'android_sdk_int': pJ6AZsczDZV5.androidInfo!.sdkInt,
        'android_id': pJ6AZsczDZV5.androidInfo!.androidId,
      });
    }

    if (pJ6AZsczDZV5.iosInfo != null) {
      final lboHnBxF86n = {
        'ios_name': pJ6AZsczDZV5.iosInfo!.name,
        'ios_machine': pJ6AZsczDZV5.iosInfo!.utsname.machine
      };

      if (pJ6AZsczDZV5.iosInfo!.identifierForVendor != null) {
        lboHnBxF86n[_obfStr(<int>[
          145,
          205,
          2,
          231,
          0,
          150,
          71,
          30,
          111,
          10,
          222,
          132
        ], <int>[
          236,
          155,
          174,
          17,
          238,
          44,
          159,
          195,
          206,
          186,
          42,
          129,
          133
        ], <int>[
          43,
          84,
          47,
          66,
          139,
          131,
          124,
          184,
          5,
          7,
          81,
          221,
          62,
          10,
          17,
          15
        ])] = pJ6AZsczDZV5.iosInfo!.identifierForVendor!;
      }

      lq5oPgbQR3fN.addAll(lboHnBxF86n);
    }

    return lq5oPgbQR3fN;
  }

  /// 发送设备信息到服务器的示例
  static Future<void> sendDeviceInfoToServer(tgQPEKCmtVv pdAJ4nbxTQCW) async {
    try {
      final l46a5bbkpd0G = buildDevicePayload(pdAJ4nbxTQCW);
      debugPrint('准备发送设备信息: $l46a5bbkpd0G');

      // 这里可以使用Dio或其他HTTP客户端发送到服务器
      // await DioClient.instance.post('/api/device-info', data: payload);
    } catch (e) {
      debugPrint('发送设备信息失败: $e');
    }
  }
}
