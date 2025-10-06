import 'package:flutter/material.dart';
import 'device_info_utils.dart';
import 'device_info_model.dart';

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

/// 设备信息使用示例
class t2L7psD4FMy {
  /// 获取完整设备信息示例
  static Future<void> getAllDeviceInfoExample() async {
    try {
      final tOIf3CD4jWV lSUj1sb8Gqkw = await tRdQJ55qzsjb.getAllDeviceInfo();
      debugPrint('完整设备信息: $lSUj1sb8Gqkw');
      debugPrint('设备型号: ${lSUj1sb8Gqkw.deviceModel}');
      debugPrint('系统版本: ${lSUj1sb8Gqkw.iosInfo?.systemVersion}');
      debugPrint('应用版本: ${lSUj1sb8Gqkw.appInfo.fullVersion}');
    } catch (e) {
      debugPrint('获取设备信息失败: $e');
    }
  }

  /// 获取设备ID示例
  static Future<void> getDeviceIdExample() async {
    final String lApLJLEsZFw = await tRdQJ55qzsjb.getDeviceId();
    debugPrint('设备ID: $lApLJLEsZFw');
  }

  /// 获取应用信息示例
  static Future<void> getAppInfoExample() async {
    try {
      final tjHzxjbEjyDE lbodYKpNzehb = await tRdQJ55qzsjb.getAppInfo();
      debugPrint('应用名称: ${lbodYKpNzehb.appName}');
      debugPrint('包名: ${lbodYKpNzehb.packageName}');
      debugPrint('版本: ${lbodYKpNzehb.fullVersion}');
      debugPrint('构建签名: ${lbodYKpNzehb.buildSignature}');
      if (lbodYKpNzehb.installerStore != null) {
        debugPrint('安装来源: ${lbodYKpNzehb.installerStore}');
      }
    } catch (e) {
      debugPrint('获取应用信息失败: $e');
    }
  }

  /// 获取Android设备信息示例
  static Future<void> getAndroidDeviceInfoExample() async {
    try {
      final t7i1PwbhAHmx? lcUNnIbgxIZ5 =
          await tRdQJ55qzsjb.getAndroidDeviceInfo();
      if (lcUNnIbgxIZ5 != null) {
        debugPrint('Android设备信息: $lcUNnIbgxIZ5');
        debugPrint('设备型号: ${lcUNnIbgxIZ5.deviceModel}');
        debugPrint('制造商: ${lcUNnIbgxIZ5.manufacturer}');
        debugPrint('系统版本: ${lcUNnIbgxIZ5.fullSystemVersion}');
        debugPrint('SDK版本: ${lcUNnIbgxIZ5.sdkInt}');
        debugPrint('是否真机: ${lcUNnIbgxIZ5.isPhysicalDevice}');
      } else {
        debugPrint(_obfStr(<int>[
          182,
          218,
          191,
          227,
          102,
          38,
          121,
          61,
          40,
          204,
          253,
          213
        ], <int>[
          185,
          37,
          224,
          45,
          174,
          168,
          209,
          116,
          216,
          28,
          41,
          21,
          70
        ], <int>[
          117,
          48,
          60,
          43,
          60,
          3,
          41,
          99,
          23,
          92,
          155,
          180,
          101,
          158,
          22,
          45
        ]));
      }
    } catch (e) {
      debugPrint('获取Android设备信息失败: $e');
    }
  }

  /// 获取iOS设备信息示例
  static Future<void> getIOSDeviceInfoExample() async {
    try {
      final tWHuTxbfAmgt? lnhSCSbVleH3 = await tRdQJ55qzsjb.getIOSDeviceInfo();
      if (lnhSCSbVleH3 != null) {
        debugPrint('iOS设备信息: $lnhSCSbVleH3');
        debugPrint('设备名称: ${lnhSCSbVleH3.name}');
        debugPrint('设备型号: ${lnhSCSbVleH3.model}');
        debugPrint('系统版本: ${lnhSCSbVleH3.fullSystemVersion}');
        debugPrint('本地化型号: ${lnhSCSbVleH3.localizedModel}');
        debugPrint('是否真机: ${lnhSCSbVleH3.isPhysicalDevice}');
        debugPrint('机器类型: ${lnhSCSbVleH3.utsname.machine}');
      } else {
        debugPrint(_obfStr(<int>[
          254,
          29,
          91,
          246,
          109,
          65,
          200,
          66,
          213,
          163,
          75,
          72
        ], <int>[
          129,
          196,
          232,
          16,
          251,
          93,
          4,
          240,
          132
        ], <int>[
          66,
          211,
          95,
          229,
          190,
          194,
          93,
          235,
          0,
          47,
          41,
          244,
          44,
          166,
          242,
          141
        ]));
      }
    } catch (e) {
      debugPrint('获取iOS设备信息失败: $e');
    }
  }
}

/// Flutter Widget 中使用设备信息的示例
class tZfk5acyPonI extends StatefulWidget {
  const tZfk5acyPonI({super.key});

  @override
  State<tZfk5acyPonI> createState() => _tqsBLPKBO0D();
}

class _tqsBLPKBO0D extends State<tZfk5acyPonI> {
  tOIf3CD4jWV? deviceInfo;
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _mdjrbHvyjey();
  }

  Future<void> _mdjrbHvyjey() async {
    try {
      setState(() {
        isLoading = true;
        error = null;
      });

      final lUslf8bWbuCZ = await tRdQJ55qzsjb.getAllDeviceInfo();
      setState(() {
        deviceInfo = lUslf8bWbuCZ;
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
                          onPressed: _mdjrbHvyjey, child: const Text('重试')),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _mBaHUG5i6Ao(_obfStr(<int>[
                        118,
                        206,
                        3,
                        46,
                        149,
                        11,
                        157,
                        172,
                        41,
                        184,
                        214,
                        90
                      ], <int>[
                        113,
                        51,
                        214,
                        93
                      ], <int>[
                        141,
                        180,
                        76,
                        232,
                        250,
                        185,
                        101,
                        31,
                        73,
                        188,
                        0,
                        61,
                        197,
                        172,
                        241,
                        83
                      ])),
                      _mjZExkbqzCjH(
                          _obfStr(<int>[
                            163,
                            73,
                            142,
                            190,
                            11,
                            151,
                            110,
                            100,
                            171,
                            145,
                            141,
                            166
                          ], <int>[
                            154,
                            114
                          ], <int>[
                            16,
                            3,
                            76,
                            241,
                            91,
                            251,
                            164,
                            1,
                            65,
                            52,
                            142,
                            99,
                            195,
                            91,
                            95,
                            179
                          ]),
                          deviceInfo!.platform),
                      _mjZExkbqzCjH(
                          _obfStr(<int>[
                            172,
                            16,
                            223,
                            35,
                            174,
                            116,
                            128,
                            65,
                            245,
                            75,
                            170,
                            5
                          ], <int>[
                            87,
                            115,
                            17,
                            97
                          ], <int>[
                            31,
                            250,
                            158,
                            27,
                            199,
                            130,
                            111,
                            178,
                            221,
                            92,
                            180,
                            220,
                            197,
                            89,
                            24,
                            19
                          ]),
                          deviceInfo!.udid),
                      _mjZExkbqzCjH(
                          _obfStr(<int>[
                            27,
                            98,
                            177,
                            74,
                            82,
                            183,
                            247,
                            14,
                            103,
                            20,
                            96,
                            45
                          ], <int>[
                            123,
                            76,
                            103,
                            217
                          ], <int>[
                            24,
                            117,
                            190,
                            140,
                            172,
                            152,
                            20,
                            98,
                            164,
                            140,
                            95,
                            50,
                            132,
                            10,
                            24,
                            247
                          ]),
                          deviceInfo!.deviceModel),
                      _mjZExkbqzCjH(
                          _obfStr(<int>[
                            109,
                            232,
                            100,
                            199,
                            99,
                            208,
                            209,
                            154,
                            0,
                            103,
                            187,
                            50
                          ], <int>[
                            19,
                            171,
                            135,
                            166
                          ], <int>[
                            64,
                            17,
                            22,
                            218,
                            98,
                            253,
                            212,
                            200,
                            29,
                            117,
                            103,
                            74,
                            114,
                            140,
                            51,
                            13
                          ]),
                          deviceInfo!.iosInfo?.systemVersion ?? ''),
                      _mjZExkbqzCjH(
                          _obfStr(<int>[
                            98,
                            170,
                            179,
                            97,
                            39,
                            234,
                            150,
                            159,
                            197,
                            96,
                            179,
                            132
                          ], <int>[
                            95,
                            253,
                            99,
                            135
                          ], <int>[
                            248,
                            39,
                            44,
                            129,
                            7,
                            125,
                            215,
                            23,
                            113,
                            254,
                            167,
                            56,
                            74,
                            147,
                            107,
                            88
                          ]),
                          deviceInfo!.isPhysicalDevice
                              ? _obfStr(<int>[
                                  53,
                                  136,
                                  33,
                                  199,
                                  86,
                                  109,
                                  108,
                                  68,
                                  234,
                                  50,
                                  236,
                                  171
                                ], <int>[
                                  149
                                ], <int>[
                                  108,
                                  188,
                                  220,
                                  124,
                                  40,
                                  124,
                                  138,
                                  94,
                                  11,
                                  218,
                                  195,
                                  205,
                                  133,
                                  139,
                                  152,
                                  231
                                ])
                              : _obfStr(<int>[
                                  24,
                                  211,
                                  99,
                                  36,
                                  8,
                                  169,
                                  43,
                                  125,
                                  54,
                                  179,
                                  150,
                                  54
                                ], <int>[
                                  92
                                ], <int>[
                                  212,
                                  10,
                                  25,
                                  77,
                                  201,
                                  203,
                                  43,
                                  93,
                                  128,
                                  252,
                                  4,
                                  41,
                                  171,
                                  99,
                                  55,
                                  54
                                ])),
                      const SizedBox(height: 20),
                      _mBaHUG5i6Ao(_obfStr(<int>[
                        173,
                        157,
                        118,
                        62,
                        207,
                        42,
                        115,
                        117,
                        119,
                        194,
                        215,
                        102
                      ], <int>[
                        141,
                        240,
                        28,
                        14
                      ], <int>[
                        61,
                        147,
                        195,
                        255,
                        222,
                        185,
                        244,
                        10,
                        221,
                        47,
                        138,
                        142,
                        115,
                        186,
                        15,
                        209
                      ])),
                      _mjZExkbqzCjH(
                          _obfStr(<int>[
                            125,
                            238,
                            35,
                            161,
                            102,
                            141,
                            234,
                            1,
                            174,
                            87,
                            57,
                            209
                          ], <int>[
                            212,
                            184,
                            143,
                            144
                          ], <int>[
                            74,
                            143,
                            111,
                            222,
                            14,
                            167,
                            119,
                            195,
                            240,
                            4,
                            194,
                            9,
                            28,
                            13,
                            238,
                            204
                          ]),
                          deviceInfo!.appInfo.appName),
                      _mjZExkbqzCjH(
                          _obfStr(<int>[
                            228,
                            43,
                            17,
                            119,
                            131,
                            187,
                            42,
                            160,
                            153,
                            26,
                            230,
                            47
                          ], <int>[
                            51,
                            218
                          ], <int>[
                            57,
                            5,
                            183,
                            62,
                            164,
                            23,
                            29,
                            159,
                            218,
                            148,
                            149,
                            16,
                            43,
                            70,
                            145,
                            242
                          ]),
                          deviceInfo!.appInfo.packageName),
                      _mjZExkbqzCjH(
                          _obfStr(<int>[
                            41,
                            203,
                            234,
                            75,
                            125,
                            50,
                            167,
                            217,
                            87,
                            218,
                            63,
                            96
                          ], <int>[
                            194,
                            20
                          ], <int>[
                            34,
                            232,
                            47,
                            143,
                            171,
                            0,
                            106,
                            127,
                            40,
                            46,
                            241,
                            253,
                            242,
                            45,
                            41,
                            159
                          ]),
                          deviceInfo!.appInfo.fullVersion),
                      _mjZExkbqzCjH(
                          _obfStr(<int>[
                            11,
                            62,
                            29,
                            106,
                            143,
                            159,
                            148,
                            227,
                            98,
                            86,
                            91,
                            136
                          ], <int>[
                            59,
                            225,
                            111,
                            114
                          ], <int>[
                            26,
                            129,
                            21,
                            45,
                            105,
                            43,
                            239,
                            232,
                            233,
                            196,
                            143,
                            85,
                            223,
                            240,
                            19,
                            68
                          ]),
                          deviceInfo!.appInfo.buildSignature),
                      if (deviceInfo!.appInfo.installerStore != null)
                        _mjZExkbqzCjH(
                            _obfStr(<int>[
                              119,
                              89,
                              147,
                              157,
                              66,
                              245,
                              220,
                              113,
                              233,
                              8,
                              10,
                              111
                            ], <int>[
                              4,
                              245,
                              53,
                              200
                            ], <int>[
                              211,
                              99,
                              237,
                              164,
                              152,
                              138,
                              118,
                              63,
                              244,
                              87,
                              241,
                              236,
                              136,
                              253,
                              22,
                              220
                            ]),
                            deviceInfo!.appInfo.installerStore!),
                      if (deviceInfo!.androidInfo != null) ...[
                        const SizedBox(height: 20),
                        _mBaHUG5i6Ao(_obfStr(<int>[
                          2,
                          171,
                          87,
                          209,
                          143,
                          227,
                          86,
                          105,
                          222,
                          80,
                          208,
                          13
                        ], <int>[
                          215,
                          214,
                          192,
                          60,
                          62,
                          246,
                          96,
                          2,
                          154,
                          35,
                          228
                        ], <int>[
                          133,
                          76,
                          135,
                          190,
                          160,
                          152,
                          2,
                          164,
                          117,
                          52,
                          252,
                          86,
                          194,
                          60,
                          128,
                          45
                        ])),
                        _mjZExkbqzCjH(
                            _obfStr(<int>[
                              218,
                              218,
                              137,
                              217,
                              128,
                              238,
                              217,
                              52,
                              60,
                              82,
                              139,
                              139
                            ], <int>[
                              128,
                              93
                            ], <int>[
                              79,
                              122,
                              196,
                              250,
                              167,
                              80,
                              253,
                              49,
                              203,
                              65,
                              145,
                              57,
                              158,
                              62,
                              26,
                              30
                            ]),
                            deviceInfo!.androidInfo!.brand),
                        _mjZExkbqzCjH(
                            _obfStr(<int>[
                              233,
                              130,
                              190,
                              149,
                              151,
                              245,
                              215,
                              208,
                              39,
                              82,
                              74,
                              13
                            ], <int>[
                              108,
                              199,
                              39
                            ], <int>[
                              23,
                              216,
                              20,
                              35,
                              115,
                              37,
                              20,
                              153,
                              55,
                              4,
                              25,
                              202,
                              195,
                              140,
                              159,
                              163
                            ]),
                            deviceInfo!.androidInfo!.manufacturer),
                        _mjZExkbqzCjH(
                            _obfStr(<int>[
                              171,
                              139,
                              176,
                              134,
                              37,
                              165,
                              249,
                              120,
                              165,
                              170,
                              135,
                              240
                            ], <int>[
                              9,
                              64
                            ], <int>[
                              62,
                              186,
                              172,
                              232,
                              154,
                              86,
                              190,
                              40,
                              47,
                              97,
                              41,
                              67,
                              120,
                              154,
                              78,
                              93
                            ]),
                            deviceInfo!.androidInfo!.product),
                        _mjZExkbqzCjH(
                            _obfStr(<int>[
                              108,
                              225,
                              205,
                              48,
                              188,
                              47,
                              145,
                              211,
                              135,
                              9,
                              139,
                              131
                            ], <int>[
                              42,
                              181
                            ], <int>[
                              26,
                              8,
                              54,
                              20,
                              208,
                              13,
                              202,
                              120,
                              94,
                              35,
                              208,
                              167,
                              242,
                              146,
                              42,
                              59
                            ]),
                            deviceInfo!.androidInfo!.hardware),
                        _mjZExkbqzCjH(
                            _obfStr(<int>[
                              173,
                              187,
                              251,
                              124,
                              125,
                              146,
                              47,
                              145,
                              250,
                              166,
                              252,
                              230
                            ], <int>[
                              152,
                              118,
                              28,
                              55,
                              198
                            ], <int>[
                              163,
                              180,
                              174,
                              36,
                              123,
                              227,
                              170,
                              111,
                              246,
                              191,
                              50,
                              54,
                              127,
                              44,
                              202,
                              171
                            ]),
                            deviceInfo!.androidInfo!.sdkInt.toString()),
                        _mjZExkbqzCjH(
                            _obfStr(<int>[
                              61,
                              62,
                              80,
                              46,
                              212,
                              0,
                              80,
                              107,
                              108,
                              185,
                              54,
                              249
                            ], <int>[
                              235,
                              245,
                              220,
                              236,
                              93,
                              128,
                              181,
                              209,
                              252,
                              109
                            ], <int>[
                              42,
                              53,
                              169,
                              141,
                              92,
                              187,
                              115,
                              149,
                              230,
                              183,
                              144,
                              5,
                              254,
                              143,
                              22,
                              81
                            ]),
                            deviceInfo!.androidInfo!.androidId),
                      ],
                      if (deviceInfo!.iosInfo != null) ...[
                        const SizedBox(height: 20),
                        _mBaHUG5i6Ao(_obfStr(<int>[
                          155,
                          184,
                          189,
                          117,
                          1,
                          73,
                          139,
                          15,
                          212,
                          207,
                          140,
                          102
                        ], <int>[
                          207,
                          212,
                          175,
                          41,
                          115,
                          131,
                          184
                        ], <int>[
                          132,
                          50,
                          203,
                          108,
                          46,
                          91,
                          20,
                          22,
                          159,
                          215,
                          114,
                          86,
                          127,
                          185,
                          168,
                          59
                        ])),
                        _mjZExkbqzCjH(
                            _obfStr(<int>[
                              83,
                              94,
                              202,
                              111,
                              229,
                              5,
                              48,
                              221,
                              3,
                              141,
                              33,
                              201
                            ], <int>[
                              34,
                              152,
                              72,
                              252
                            ], <int>[
                              74,
                              175,
                              227,
                              233,
                              118,
                              85,
                              81,
                              60,
                              10,
                              18,
                              6,
                              111,
                              2,
                              31,
                              106,
                              181
                            ]),
                            deviceInfo!.iosInfo!.name),
                        _mjZExkbqzCjH(
                            _obfStr(<int>[
                              134,
                              50,
                              138,
                              48,
                              182,
                              242,
                              61,
                              241,
                              218,
                              237,
                              240,
                              42
                            ], <int>[
                              246,
                              254,
                              11,
                              230,
                              130
                            ], <int>[
                              26,
                              243,
                              204,
                              152,
                              154,
                              236,
                              208,
                              195,
                              235,
                              79,
                              164,
                              225,
                              132,
                              223,
                              128,
                              119
                            ]),
                            deviceInfo!.iosInfo!.localizedModel),
                        _mjZExkbqzCjH(
                            _obfStr(<int>[
                              70,
                              9,
                              181,
                              112,
                              169,
                              175,
                              231,
                              86,
                              182,
                              144,
                              21,
                              117
                            ], <int>[
                              35,
                              24,
                              96,
                              172
                            ], <int>[
                              191,
                              116,
                              201,
                              208,
                              234,
                              65,
                              106,
                              207,
                              105,
                              15,
                              146,
                              249,
                              77,
                              178,
                              227,
                              143
                            ]),
                            deviceInfo!.iosInfo!.utsname.machine),
                        if (deviceInfo!.iosInfo!.identifierForVendor != null)
                          _mjZExkbqzCjH(
                              _obfStr(<int>[
                                112,
                                2,
                                88,
                                62,
                                250,
                                238,
                                91,
                                55,
                                109,
                                67,
                                44,
                                66
                              ], <int>[
                                203,
                                204,
                                110,
                                227,
                                131
                              ], <int>[
                                215,
                                217,
                                255,
                                223,
                                47,
                                195,
                                178,
                                84,
                                51,
                                45,
                                45,
                                103,
                                168,
                                45,
                                209,
                                203
                              ]),
                              deviceInfo!.iosInfo!.identifierForVendor!),
                      ],
                      const SizedBox(height: 20),
                      _mBaHUG5i6Ao(_obfStr(<int>[
                        175,
                        35,
                        240,
                        136,
                        248,
                        45,
                        133,
                        188,
                        205,
                        45,
                        248,
                        174
                      ], <int>[
                        43,
                        174,
                        135,
                        240
                      ], <int>[
                        219,
                        133,
                        160,
                        94,
                        167,
                        85,
                        114,
                        92,
                        46,
                        175,
                        177,
                        163,
                        210,
                        36,
                        42,
                        185
                      ])),
                      _mjZExkbqzCjH(
                        _obfStr(<int>[
                          212,
                          168,
                          176,
                          10,
                          207,
                          200,
                          11,
                          169,
                          57,
                          13,
                          128,
                          110
                        ], <int>[
                          206,
                          201,
                          190,
                          59
                        ], <int>[
                          9,
                          69,
                          61,
                          217,
                          125,
                          66,
                          105,
                          23,
                          83,
                          65,
                          65,
                          201,
                          152,
                          115,
                          39,
                          175
                        ]),
                        '${deviceInfo!.timestamp.year}-${deviceInfo!.timestamp.month.toString().padLeft(2, _obfStr(<int>[
                                  123,
                                  36,
                                  206,
                                  212,
                                  55,
                                  74,
                                  151,
                                  216,
                                  177,
                                  159,
                                  168,
                                  156
                                ], <int>[
                                  173
                                ], <int>[
                                  182,
                                  14,
                                  52,
                                  158,
                                  69,
                                  96,
                                  5,
                                  128,
                                  131,
                                  186,
                                  164,
                                  33,
                                  219,
                                  89,
                                  43,
                                  108
                                ]))}-${deviceInfo!.timestamp.day.toString().padLeft(2, _obfStr(<int>[17, 162, 89, 136, 158, 38, 65, 211, 228, 253, 190, 107], <int>[51], <int>[36, 173, 208, 135, 203, 164, 201, 226, 230, 186, 9, 132, 123, 72, 252, 180]))} '
                        '${deviceInfo!.timestamp.hour.toString().padLeft(2, _obfStr(<int>[
                                  12,
                                  224,
                                  235,
                                  241,
                                  202,
                                  244,
                                  179,
                                  179,
                                  66,
                                  209,
                                  238,
                                  247
                                ], <int>[
                                  113
                                ], <int>[
                                  205,
                                  114,
                                  106,
                                  34,
                                  216,
                                  166,
                                  106,
                                  152,
                                  96,
                                  250,
                                  78,
                                  141,
                                  41,
                                  145,
                                  121,
                                  217
                                ]))}:${deviceInfo!.timestamp.minute.toString().padLeft(2, _obfStr(<int>[242, 31, 190, 196, 25, 195, 33, 67, 121, 153, 165, 201], <int>[205], <int>[45, 247, 80, 145, 57, 223, 215, 61, 85, 22, 37, 32, 49, 18, 85, 131]))}:${deviceInfo!.timestamp.second.toString().padLeft(2, _obfStr(<int>[238, 232, 130, 164, 157, 91, 220, 249, 129, 79, 140, 35], <int>[228], <int>[86, 193, 199, 76, 94, 65, 217, 207, 64, 209, 162, 140, 145, 178, 153, 1]))}',
                      ),
                    ],
                  ),
                ),
      floatingActionButton: FloatingActionButton(
          onPressed: _mdjrbHvyjey, child: const Icon(Icons.refresh)),
    );
  }

  Widget _mBaHUG5i6Ao(String pIDIanYYUOf) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        pIDIanYYUOf,
        style: const TextStyle(
            fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue),
      ),
    );
  }

  Widget _mjZExkbqzCjH(String pvysONb0nXjB, String pmPYWYbUrgDx) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$pvysONb0nXjB:',
              style: const TextStyle(
                  fontWeight: FontWeight.w500, color: Colors.grey),
            ),
          ),
          Expanded(
              child: Text(pmPYWYbUrgDx, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}

/// 在应用启动时收集设备信息的示例
class tA7jzscoda1b {
  static Future<tOIf3CD4jWV?> collectDeviceInfo() async {
    try {
      final lmM5JCbinraJ = await tRdQJ55qzsjb.getAllDeviceInfo();

      debugPrint(_obfStr(<int>[
        35,
        135,
        164,
        160,
        104,
        144,
        217,
        194,
        94,
        129,
        218,
        248
      ], <int>[
        228,
        121,
        165,
        125,
        70,
        16,
        27,
        54,
        71
      ], <int>[
        213,
        146,
        128,
        116,
        236,
        124,
        22,
        2,
        90,
        178,
        171,
        211,
        202,
        192,
        232,
        196
      ]));
      debugPrint('- 设备ID: ${lmM5JCbinraJ.udid}');
      debugPrint('- 设备型号: ${lmM5JCbinraJ.deviceModel}');
      debugPrint('- 系统版本: ${lmM5JCbinraJ.iosInfo?.systemVersion}');
      debugPrint('- 应用版本: ${lmM5JCbinraJ.appInfo.fullVersion}');
      debugPrint('- 是否真机: ${lmM5JCbinraJ.isPhysicalDevice}');

      return lmM5JCbinraJ;
    } catch (e) {
      debugPrint('收集设备信息失败: $e');
      return null;
    }
  }

  /// 构建用于发送到服务器的设备信息负载
  static Map<String, dynamic> buildDevicePayload(tOIf3CD4jWV pE1ByKbnhVjF) {
    final lGgTEdbHCl76 = {
      'device_id': pE1ByKbnhVjF.udid,
      'platform': pE1ByKbnhVjF.platform,
      'device_model': pE1ByKbnhVjF.deviceModel,
      'system_version': pE1ByKbnhVjF.iosInfo?.systemVersion,
      'is_physical_device': pE1ByKbnhVjF.isPhysicalDevice,
      'app_name': pE1ByKbnhVjF.appInfo.appName,
      'app_version': pE1ByKbnhVjF.appInfo.fullVersion,
      'package_name': pE1ByKbnhVjF.appInfo.packageName,
      'timestamp': pE1ByKbnhVjF.timestamp.millisecondsSinceEpoch,
    };

    if (pE1ByKbnhVjF.androidInfo != null) {
      lGgTEdbHCl76.addAll({
        'android_brand': pE1ByKbnhVjF.androidInfo!.brand,
        'android_manufacturer': pE1ByKbnhVjF.androidInfo!.manufacturer,
        'android_sdk_int': pE1ByKbnhVjF.androidInfo!.sdkInt,
        'android_id': pE1ByKbnhVjF.androidInfo!.androidId,
      });
    }

    if (pE1ByKbnhVjF.iosInfo != null) {
      final lCziHD1dkPhb = {
        'ios_name': pE1ByKbnhVjF.iosInfo!.name,
        'ios_machine': pE1ByKbnhVjF.iosInfo!.utsname.machine
      };

      if (pE1ByKbnhVjF.iosInfo!.identifierForVendor != null) {
        lCziHD1dkPhb[_obfStr(<int>[
          29,
          126,
          155,
          184,
          137,
          255,
          243,
          120,
          97,
          150,
          79,
          103
        ], <int>[
          172,
          129,
          127,
          114,
          56,
          228,
          131,
          35,
          17,
          4,
          251,
          214,
          115
        ], <int>[
          152,
          58,
          235,
          114,
          228,
          233,
          36,
          79,
          166,
          145,
          103,
          34,
          100,
          26,
          38,
          103
        ])] = pE1ByKbnhVjF.iosInfo!.identifierForVendor!;
      }

      lGgTEdbHCl76.addAll(lCziHD1dkPhb);
    }

    return lGgTEdbHCl76;
  }

  /// 发送设备信息到服务器的示例
  static Future<void> sendDeviceInfoToServer(tOIf3CD4jWV pBCd1wbcSLag) async {
    try {
      final lWMWvqGuiEm = buildDevicePayload(pBCd1wbcSLag);
      debugPrint('准备发送设备信息: $lWMWvqGuiEm');

      // 这里可以使用Dio或其他HTTP客户端发送到服务器
      // await DioClient.instance.post('/api/device-info', data: payload);
    } catch (e) {
      debugPrint('发送设备信息失败: $e');
    }
  }
}
