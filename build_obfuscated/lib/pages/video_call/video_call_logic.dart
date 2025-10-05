import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zego_express_engine/zego_express_engine.dart';

import '../../services/user_service.dart';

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

class to1opCbYztHhb extends GetxController {
  static const int appID = 456299394;
  static final String appSign = _obfStr(<int>[
    37,
    141,
    185,
    37,
    83,
    148,
    146,
    223,
    96,
    164,
    76,
    234
  ], <int>[
    10,
    160,
    166,
    192,
    124,
    238,
    187,
    63,
    68,
    210,
    38,
    35,
    166,
    183,
    248,
    36,
    112,
    174,
    63,
    11,
    162,
    73,
    215,
    163,
    168,
    105,
    76,
    109,
    108,
    83,
    108,
    100,
    2,
    51,
    152,
    232,
    107,
    179,
    203,
    118,
    150,
    190,
    72,
    130,
    66,
    11,
    52,
    4,
    210,
    211,
    143,
    147,
    208,
    49,
    20,
    87,
    55,
    183,
    185,
    237,
    101,
    70,
    155,
    186
  ], <int>[
    53,
    95,
    63,
    108,
    134,
    20,
    87,
    140,
    161,
    69,
    212,
    74,
    238,
    104,
    91,
    125
  ]);

  final String roomID = _obfStr(<int>[
    196,
    241,
    12,
    53,
    15,
    16,
    226,
    172,
    73,
    40,
    8,
    227
  ], <int>[
    59,
    193,
    3,
    61
  ], <int>[
    113,
    75,
    59,
    188,
    33,
    100,
    129,
    206,
    205,
    33,
    120,
    159,
    155,
    229,
    193,
    255
  ]);
  final String streamID = "main_stream-${tbut8icXHKmL.to.uid}";
  final String userID = tbut8icXHKmL.to.uid.toString();

  final RxBool isEngineCreated = false.obs;
  final RxBool isInRoom = false.obs;
  final RxBool isPublishing = false.obs;
  final RxBool isPlaying = false.obs;
  final RxBool isCameraOn = true.obs;
  final RxBool isMicrophoneOn = true.obs;
  final RxBool isLoading = false.obs;
  final RxString connectionStatus = _obfStr(<int>[
    130,
    162,
    203,
    49,
    101,
    55,
    174,
    182,
    176,
    21,
    19,
    228
  ], <int>[
    123,
    31,
    138
  ], <int>[
    123,
    159,
    165,
    68,
    8,
    221,
    59,
    100,
    128,
    156,
    191,
    119,
    123,
    194,
    107,
    110
  ]).obs;

  // 播放流列表
  final RxList<String> playStreamList = <String>[].obs;

  // 视频视图
  final Rxn<Widget> previewViewWidget = Rxn<Widget>();
  final Rxn<Widget> playViewWidget = Rxn<Widget>();
  int? previewViewID;
  int? playViewID;

  @override
  void onInit() {
    super.onInit();
    _mlykc94GVli();
  }

  @override
  void onClose() {
    _mHTWweIdtOk();
    super.onClose();
  }

  Future<void> _mRt8di9AKQ1() async {
    if (!isEngineCreated.value) {
      Get.snackbar(
          _obfStr(<int>[
            4,
            162,
            220,
            65,
            46,
            249,
            140,
            145,
            61,
            33,
            88,
            123
          ], <int>[
            42,
            177
          ], <int>[
            142,
            86,
            183,
            173,
            176,
            132,
            132,
            79,
            203,
            227,
            185,
            140,
            194,
            45,
            207,
            76
          ]),
          _obfStr(<int>[
            126,
            151,
            1,
            177,
            254,
            217,
            119,
            77,
            75,
            177,
            174,
            206
          ], <int>[
            104,
            49,
            251,
            227,
            85,
            194,
            104,
            110,
            0,
            209,
            146,
            167,
            207,
            253
          ], <int>[
            27,
            5,
            238,
            112,
            50,
            179,
            201,
            71,
            61,
            146,
            234,
            107,
            116,
            89,
            210,
            29
          ]));
      return;
    }

    try {
      // 创建预览视图
      Get.snackbar(
          _obfStr(<int>[
            178,
            75,
            184,
            178,
            203,
            48,
            170,
            152,
            236,
            119,
            206,
            70
          ], <int>[
            155,
            172
          ], <int>[
            53,
            16,
            226,
            214,
            36,
            165,
            139,
            91,
            55,
            57,
            135,
            206,
            52,
            224,
            146,
            134
          ]),
          _obfStr(<int>[
            73,
            89,
            5,
            184,
            75,
            129,
            107,
            190,
            241,
            120,
            206,
            234
          ], <int>[
            195,
            97,
            188,
            190,
            182,
            127,
            113,
            126
          ], <int>[
            249,
            206,
            27,
            201,
            131,
            142,
            132,
            148,
            94,
            16,
            63,
            192,
            129,
            0,
            33,
            184
          ]));
      previewViewWidget.value =
          await ZegoExpressEngine.instance.createCanvasView((pWJQ5VbP116N) {
        previewViewID = pWJQ5VbP116N;
        // Set the preview canvas
        ZegoCanvas lGVs7nbgGmpQ = ZegoCanvas.view(pWJQ5VbP116N);

        // Start preview
        ZegoExpressEngine.instance.startPreview(canvas: lGVs7nbgGmpQ);
        Get.snackbar(
            _obfStr(<int>[
              143,
              67,
              9,
              97,
              78,
              62,
              15,
              194,
              70,
              114,
              136,
              74
            ], <int>[
              240,
              173
            ], <int>[
              102,
              154,
              246,
              37,
              255,
              200,
              185,
              52,
              197,
              7,
              77,
              72,
              95,
              224,
              130,
              254
            ]),
            '预览视图ID: $pWJQ5VbP116N');
      });

      // 创建播放视图
      Get.snackbar(
          _obfStr(<int>[
            162,
            244,
            203,
            255,
            57,
            221,
            49,
            197,
            198,
            38,
            185,
            210
          ], <int>[
            196,
            60
          ], <int>[
            55,
            139,
            74,
            91,
            138,
            244,
            181,
            61,
            186,
            93,
            101,
            115,
            126,
            138,
            8,
            89
          ]),
          _obfStr(<int>[
            158,
            169,
            16,
            220,
            91,
            46,
            35,
            189,
            13,
            40,
            127,
            69
          ], <int>[
            188,
            6,
            21,
            74,
            151,
            70,
            33,
            92
          ], <int>[
            248,
            178,
            181,
            228,
            200,
            121,
            239,
            15,
            120,
            138,
            194,
            196,
            68,
            203,
            182,
            125
          ]));

      Get.snackbar(
          _obfStr(<int>[
            145,
            247,
            74,
            62,
            195,
            19,
            254,
            14,
            251,
            135,
            240,
            149
          ], <int>[
            219,
            49
          ], <int>[
            125,
            238,
            80,
            29,
            15,
            23,
            1,
            19,
            76,
            84,
            51,
            167,
            14,
            10,
            56,
            166
          ]),
          _obfStr(<int>[
            153,
            189,
            2,
            166,
            160,
            9,
            173,
            79,
            40,
            90,
            162,
            139
          ], <int>[
            11,
            209,
            90,
            29,
            241,
            38,
            114,
            58
          ], <int>[
            243,
            188,
            204,
            94,
            199,
            96,
            35,
            15,
            173,
            53,
            107,
            195,
            7,
            77,
            29,
            213
          ]));
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            99,
            35,
            92,
            181,
            70,
            119,
            161,
            207,
            78,
            230,
            113,
            240
          ], <int>[
            197,
            68
          ], <int>[
            14,
            207,
            120,
            128,
            100,
            40,
            77,
            148,
            77,
            140,
            88,
            180,
            8,
            134,
            174,
            78
          ]),
          '创建视频视图失败: $e');
    }
  }

  Future<void> _mlykc94GVli() async {
    if (isEngineCreated.value) return;

    try {
      // 申请权限
      await _maHJZSbFYjB0();

      // 创建引擎
      ZegoEngineProfile lNDaG5ehHcO = ZegoEngineProfile(
        appID,
        ZegoScenario.General,
        appSign: appSign,
        enablePlatformView: true,
      );

      await ZegoExpressEngine.createEngineWithProfile(lNDaG5ehHcO);

      // 设置回调监听
      _mHWiaxEIbVl();

      isEngineCreated.value = true;
      joinRoom();
      connectionStatus.value = _obfStr(<int>[
        119,
        44,
        115,
        110,
        22,
        152,
        136,
        156,
        117,
        38,
        91,
        101
      ], <int>[
        2,
        28,
        46,
        175,
        169
      ], <int>[
        78,
        7,
        12,
        92,
        18,
        230,
        252,
        177,
        142,
        2,
        170,
        115,
        166,
        244,
        171,
        184
      ]);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            68,
            101,
            188,
            192,
            189,
            227,
            82,
            118,
            209,
            137,
            86,
            41
          ], <int>[
            93,
            67
          ], <int>[
            81,
            221,
            172,
            206,
            70,
            27,
            255,
            38,
            124,
            4,
            80,
            26,
            206,
            233,
            199,
            71
          ]),
          '初始化ZEGO引擎失败: $e');
    }
  }

  void _mHWiaxEIbVl() {
    // 房间状态更新
    ZegoExpressEngine.onRoomStateUpdate = (String pgKluTbeDK4V,
        ZegoRoomState pgI2x1iokg1,
        int pcPANwOIiFs,
        Map<String, dynamic> pi1zB0bLb9TD) {
      if (pgI2x1iokg1 == ZegoRoomState.Connected) {
        isInRoom.value = true;
        connectionStatus.value = _obfStr(<int>[
          138,
          121,
          3,
          56,
          163,
          112,
          39,
          118,
          34,
          245,
          113,
          204
        ], <int>[
          135,
          232,
          68,
          136,
          235
        ], <int>[
          71,
          118,
          138,
          149,
          140,
          18,
          38,
          56,
          120,
          153,
          153,
          13,
          105,
          116,
          49,
          90
        ]);
      } else if (pgI2x1iokg1 == ZegoRoomState.Disconnected) {
        isInRoom.value = false;
        connectionStatus.value = _obfStr(<int>[
          146,
          138,
          148,
          177,
          217,
          199,
          81,
          98,
          215,
          229,
          88,
          148
        ], <int>[
          171,
          66,
          122,
          97,
          183
        ], <int>[
          130,
          43,
          159,
          196,
          164,
          2,
          240,
          144,
          129,
          214,
          114,
          254,
          28,
          62,
          113,
          43
        ]);
      }
    };

    // 房间流更新
    ZegoExpressEngine.onRoomStreamUpdate = (String pkuuZecXPC6V,
        ZegoUpdateType pK02sSPVJj,
        List<ZegoStream> p6Z0uqb56ZEp,
        Map<String, dynamic> psgZaCPxLCfb) {
      if (pK02sSPVJj == ZegoUpdateType.Add) {
        for (ZegoStream stream in p6Z0uqb56ZEp) {
          if (stream.streamID != streamID) {
            playStreamList.add(stream.streamID);
            _m21HFHJItxbb(stream.streamID);
          }
        }
      } else if (pK02sSPVJj == ZegoUpdateType.Delete) {
        for (ZegoStream stream in p6Z0uqb56ZEp) {
          playStreamList.remove(stream.streamID);
          _m3Xpk9bel5LN(stream.streamID);
        }
      }
    };

    // 推流状态更新
    ZegoExpressEngine.onPublisherStateUpdate = (String pRymm2b0ixVH,
        ZegoPublisherState pIT74WbpjRuT,
        int pinGUAQZiWf,
        Map<String, dynamic> pjqCoKraOZg) {
      if (pIT74WbpjRuT == ZegoPublisherState.Publishing) {
        isPublishing.value = true;
      } else if (pIT74WbpjRuT == ZegoPublisherState.NoPublish) {
        isPublishing.value = false;
      }
    };

    // 拉流状态更新
    ZegoExpressEngine.onPlayerStateUpdate = (String pYyLC0blMJ4t,
        ZegoPlayerState pUwKSrc19NIg,
        int psupNjq6J22,
        Map<String, dynamic> pM14Bhv127e) {
      if (pUwKSrc19NIg == ZegoPlayerState.Playing) {
        isPlaying.value = true;
      } else if (pUwKSrc19NIg == ZegoPlayerState.NoPlay) {
        isPlaying.value = false;
      }
    };
  }

  Future<void> _maHJZSbFYjB0() async {
    Map<Permission, PermissionStatus> lHXn0qc4jumz =
        await [Permission.camera, Permission.microphone].request();

    if (lHXn0qc4jumz[Permission.camera] != PermissionStatus.granted ||
        lHXn0qc4jumz[Permission.microphone] != PermissionStatus.granted) {
      throw Exception(_obfStr(<int>[
        62,
        131,
        126,
        56,
        109,
        10,
        180,
        15,
        90,
        144,
        92,
        93
      ], <int>[
        216,
        29,
        143,
        116,
        183,
        170,
        185,
        210,
        52,
        21
      ], <int>[
        0,
        98,
        236,
        91,
        43,
        128,
        149,
        150,
        157,
        194,
        242,
        91,
        96,
        104,
        40,
        242
      ]));
    }
  }

  Future<void> joinRoom() async {
    if (!isEngineCreated.value || isInRoom.value) return;

    isLoading.value = true;
    connectionStatus.value = _obfStr(<int>[
      225,
      205,
      231,
      78,
      103,
      213,
      34,
      109,
      56,
      193,
      219,
      67
    ], <int>[
      180,
      242,
      146,
      185,
      103,
      8,
      2,
      154,
      198
    ], <int>[
      51,
      217,
      162,
      117,
      93,
      142,
      140,
      223,
      120,
      215,
      114,
      159,
      150,
      103,
      161,
      121
    ]);

    try {
      ZegoUser lH1xgclchlU = ZegoUser.id(userID);
      ZegoRoomConfig lD4KsUmZ0DX = ZegoRoomConfig.defaultConfig();
      lD4KsUmZ0DX.isUserStatusNotify = true;

      await ZegoExpressEngine.instance
          .loginRoom(roomID, lH1xgclchlU, config: lD4KsUmZ0DX);

      _mRt8di9AKQ1();

      // 开始推流
      await _m06rUcLLquM();
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            57,
            6,
            145,
            118,
            78,
            58,
            50,
            250,
            151,
            226,
            74,
            194
          ], <int>[
            54,
            3
          ], <int>[
            41,
            93,
            166,
            31,
            68,
            41,
            191,
            70,
            170,
            202,
            135,
            22,
            175,
            209,
            31,
            49
          ]),
          '加入房间失败: $e');
      connectionStatus.value = _obfStr(<int>[
        54,
        65,
        186,
        20,
        179,
        118,
        23,
        147,
        167,
        13,
        248,
        123
      ], <int>[
        54,
        97,
        15,
        57,
        190,
        238
      ], <int>[
        141,
        112,
        143,
        211,
        205,
        43,
        182,
        91,
        61,
        80,
        255,
        62,
        254,
        42,
        99,
        48
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> leaveRoom() async {
    if (!isInRoom.value) return;

    isLoading.value = true;
    connectionStatus.value = _obfStr(<int>[
      64,
      125,
      239,
      168,
      82,
      6,
      22,
      161,
      9,
      99,
      181,
      158
    ], <int>[
      202,
      100,
      201,
      167,
      143,
      28,
      34,
      7,
      34
    ], <int>[
      106,
      252,
      19,
      77,
      201,
      193,
      38,
      202,
      137,
      144,
      32,
      115,
      114,
      48,
      132,
      243
    ]);

    try {
      // 停止推流
      await _miGlZl37XLT();

      // 停止所有拉流
      for (String streamID in playStreamList) {
        await _m3Xpk9bel5LN(streamID);
      }
      playStreamList.clear();

      // 退出房间
      await ZegoExpressEngine.instance.logoutRoom(roomID);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            220,
            45,
            122,
            101,
            232,
            160,
            191,
            177,
            77,
            145,
            1,
            86
          ], <int>[
            194,
            160
          ], <int>[
            5,
            163,
            54,
            166,
            126,
            111,
            134,
            57,
            13,
            58,
            118,
            141,
            151,
            130,
            231,
            93
          ]),
          '离开房间失败: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _m06rUcLLquM() async {
    if (isPublishing.value || previewViewID == null) return;

    try {
      // 开始预览
      ZegoCanvas lZyflhbVg43I = ZegoCanvas.view(previewViewID!);
      await ZegoExpressEngine.instance.startPreview(canvas: lZyflhbVg43I);

      // 开始推流
      await ZegoExpressEngine.instance.startPublishingStream(streamID);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            189,
            144,
            59,
            73,
            22,
            150,
            54,
            210,
            48,
            253,
            208,
            89
          ], <int>[
            165,
            147
          ], <int>[
            248,
            251,
            160,
            230,
            73,
            15,
            182,
            230,
            44,
            251,
            47,
            5,
            40,
            98,
            123,
            138
          ]),
          '开始推流失败: $e');
    }
  }

  Future<void> _miGlZl37XLT() async {
    if (!isPublishing.value) return;

    try {
      await ZegoExpressEngine.instance.stopPublishingStream();
      await ZegoExpressEngine.instance.stopPreview();
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            176,
            81,
            150,
            108,
            78,
            224,
            226,
            34,
            188,
            133,
            178,
            24
          ], <int>[
            221,
            185
          ], <int>[
            13,
            168,
            182,
            56,
            20,
            116,
            21,
            105,
            129,
            174,
            229,
            202,
            213,
            2,
            230,
            233
          ]),
          '停止推流失败: $e');
    }
  }

  Future<void> _m21HFHJItxbb(String pJbAdac5bgIP) async {
    try {
      playViewWidget.value = await ZegoExpressEngine.instance
          .createCanvasView((plvxopbawb5jb) async {
        playViewID = plvxopbawb5jb;
        ZegoCanvas lUXwxq6PgPO = ZegoCanvas.view(playViewID!);
        await ZegoExpressEngine.instance
            .startPlayingStream(pJbAdac5bgIP, canvas: lUXwxq6PgPO);
      });
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            199,
            74,
            87,
            168,
            0,
            72,
            235,
            34,
            13,
            109,
            124,
            180
          ], <int>[
            221,
            171
          ], <int>[
            255,
            159,
            194,
            56,
            152,
            87,
            189,
            141,
            125,
            229,
            95,
            128,
            149,
            41,
            208,
            55
          ]),
          '开始拉流失败: $e');
    }
  }

  Future<void> _m3Xpk9bel5LN(String pe3NHyb3c4WN) async {
    try {
      await ZegoExpressEngine.instance.stopPlayingStream(pe3NHyb3c4WN);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            234,
            54,
            229,
            42,
            179,
            75,
            186,
            170,
            102,
            137,
            155,
            219
          ], <int>[
            162,
            247
          ], <int>[
            73,
            165,
            51,
            190,
            201,
            160,
            35,
            143,
            196,
            91,
            209,
            221,
            85,
            239,
            107,
            101
          ]),
          '停止拉流失败: $e');
    }
  }

  void toggleCamera() async {
    isCameraOn.value = !isCameraOn.value;
    try {
      await ZegoExpressEngine.instance.enableCamera(isCameraOn.value);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            10,
            116,
            94,
            61,
            218,
            206,
            249,
            247,
            61,
            48,
            60,
            209
          ], <int>[
            174,
            207
          ], <int>[
            244,
            197,
            103,
            207,
            109,
            67,
            51,
            53,
            229,
            12,
            201,
            188,
            225,
            141,
            96,
            53
          ]),
          '切换摄像头失败: $e');
      isCameraOn.value = !isCameraOn.value; // 恢复状态
    }
  }

  void toggleMicrophone() async {
    isMicrophoneOn.value = !isMicrophoneOn.value;
    try {
      await ZegoExpressEngine.instance.muteMicrophone(!isMicrophoneOn.value);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            154,
            45,
            8,
            9,
            35,
            41,
            244,
            86,
            172,
            54,
            46,
            209
          ], <int>[
            99,
            215
          ], <int>[
            205,
            168,
            87,
            26,
            138,
            0,
            191,
            85,
            118,
            221,
            137,
            39,
            146,
            170,
            36,
            210
          ]),
          '切换麦克风失败: $e');
      isMicrophoneOn.value = !isMicrophoneOn.value; // 恢复状态
    }
  }

  void switchCamera() async {
    try {
      await ZegoExpressEngine.instance.useFrontCamera(true);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            81,
            25,
            78,
            198,
            140,
            155,
            85,
            126,
            17,
            136,
            143,
            142
          ], <int>[
            71,
            226
          ], <int>[
            220,
            150,
            87,
            36,
            129,
            92,
            50,
            102,
            10,
            7,
            211,
            151,
            224,
            17,
            110,
            177
          ]),
          '切换摄像头失败: $e');
    }
  }

  void _mHTWweIdtOk() async {
    try {
      if (isInRoom.value) {
        await leaveRoom();
      }

      // 销毁视频视图
      if (previewViewID != null) {
        await ZegoExpressEngine.instance.destroyCanvasView(previewViewID!);
        previewViewID = null;
        previewViewWidget.value = null;
      }

      if (playViewID != null) {
        await ZegoExpressEngine.instance.destroyCanvasView(playViewID!);
        playViewID = null;
        playViewWidget.value = null;
      }

      if (isEngineCreated.value) {
        await ZegoExpressEngine.destroyEngine();
        isEngineCreated.value = false;
      }
    } catch (e) {
      debugPrint('清理资源失败: $e');
    }
  }
}
