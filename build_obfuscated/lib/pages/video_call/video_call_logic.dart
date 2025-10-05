import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zego_express_engine/zego_express_engine.dart';

import '../../services/user_service.dart';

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

class tpBM3Cb2G9Ct extends GetxController {
  static const int appID = 456299394;
  static final String appSign = _obfStr(<int>[
    228,
    119,
    20,
    106,
    55,
    22,
    112,
    121,
    79,
    253,
    130,
    141
  ], <int>[
    170,
    144,
    170,
    36,
    141,
    215,
    232,
    40,
    192,
    22,
    238,
    113,
    224,
    38,
    64,
    23,
    188,
    178,
    100,
    235,
    160,
    84,
    178,
    39,
    185,
    3,
    183,
    218,
    152,
    208,
    217,
    202,
    36,
    87,
    113,
    93,
    97,
    120,
    95,
    182,
    79,
    40,
    108,
    146,
    77,
    33,
    43,
    43,
    167,
    7,
    221,
    131,
    17,
    17,
    130,
    28,
    252,
    224,
    53,
    235,
    163,
    175,
    29,
    115
  ], <int>[
    172,
    158,
    59,
    118,
    80,
    99,
    242,
    89,
    30,
    219,
    124,
    18,
    220,
    218,
    22,
    20
  ]);

  final String roomID = _obfStr(<int>[
    43,
    76,
    214,
    201,
    124,
    151,
    167,
    68,
    60,
    183,
    82,
    22
  ], <int>[
    161,
    208,
    18,
    242
  ], <int>[
    252,
    160,
    194,
    32,
    144,
    254,
    110,
    247,
    193,
    125,
    246,
    47,
    189,
    24,
    75,
    132
  ]);
  final String streamID = "main_stream-${tL4btwbgMsml.to.uid}";
  final String userID = tL4btwbgMsml.to.uid.toString();

  final RxBool isEngineCreated = false.obs;
  final RxBool isInRoom = false.obs;
  final RxBool isPublishing = false.obs;
  final RxBool isPlaying = false.obs;
  final RxBool isCameraOn = true.obs;
  final RxBool isMicrophoneOn = true.obs;
  final RxBool isLoading = false.obs;
  final RxString connectionStatus = _obfStr(<int>[
    126,
    163,
    116,
    145,
    159,
    232,
    22,
    134,
    251,
    221,
    207,
    79
  ], <int>[
    107,
    160,
    10
  ], <int>[
    141,
    151,
    169,
    231,
    19,
    138,
    74,
    124,
    249,
    17,
    119,
    71,
    137,
    249,
    223,
    49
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
    _mG9AOIJjaSbb();
  }

  @override
  void onClose() {
    _maweAkb9217l();
    super.onClose();
  }

  Future<void> _mmoDqv3daw8() async {
    if (!isEngineCreated.value) {
      Get.snackbar(
          _obfStr(<int>[
            144,
            229,
            88,
            206,
            210,
            77,
            234,
            169,
            88,
            17,
            220,
            78
          ], <int>[
            179,
            234
          ], <int>[
            150,
            198,
            31,
            216,
            154,
            120,
            133,
            30,
            85,
            201,
            117,
            170,
            244,
            223,
            151,
            132
          ]),
          _obfStr(<int>[
            8,
            198,
            180,
            78,
            106,
            32,
            207,
            152,
            116,
            247,
            222,
            153
          ], <int>[
            228,
            1,
            131,
            14,
            4,
            44,
            254,
            106,
            163,
            132,
            226,
            136,
            140,
            150
          ], <int>[
            19,
            123,
            217,
            136,
            81,
            36,
            47,
            41,
            66,
            225,
            36,
            148,
            27,
            67,
            5,
            84
          ]));
      return;
    }

    try {
      // 创建预览视图
      Get.snackbar(
          _obfStr(<int>[
            186,
            182,
            130,
            80,
            73,
            110,
            100,
            50,
            55,
            70,
            223,
            63
          ], <int>[
            191,
            29
          ], <int>[
            193,
            241,
            38,
            147,
            230,
            239,
            108,
            143,
            180,
            8,
            101,
            245,
            31,
            227,
            49,
            232
          ]),
          _obfStr(<int>[
            129,
            175,
            121,
            138,
            230,
            142,
            137,
            158,
            42,
            209,
            113,
            121
          ], <int>[
            140,
            161,
            158,
            78,
            218,
            86,
            108,
            158
          ], <int>[
            248,
            24,
            153,
            90,
            207,
            148,
            209,
            132,
            14,
            141,
            142,
            172,
            111,
            30,
            12,
            177
          ]));
      previewViewWidget.value =
          await ZegoExpressEngine.instance.createCanvasView((pMouoRbszS9ib) {
        previewViewID = pMouoRbszS9ib;
        // Set the preview canvas
        ZegoCanvas lnO3RmbskgEx = ZegoCanvas.view(pMouoRbszS9ib);

        // Start preview
        ZegoExpressEngine.instance.startPreview(canvas: lnO3RmbskgEx);
        Get.snackbar(
            _obfStr(<int>[
              253,
              243,
              91,
              231,
              223,
              83,
              169,
              45,
              250,
              199,
              141,
              109
            ], <int>[
              170,
              61
            ], <int>[
              74,
              116,
              85,
              172,
              144,
              19,
              247,
              175,
              199,
              181,
              202,
              35,
              49,
              54,
              226,
              153
            ]),
            '预览视图ID: $pMouoRbszS9ib');
      });

      // 创建播放视图
      Get.snackbar(
          _obfStr(<int>[
            124,
            86,
            60,
            84,
            142,
            247,
            171,
            147,
            52,
            59,
            253,
            35
          ], <int>[
            131,
            127
          ], <int>[
            5,
            180,
            87,
            30,
            240,
            107,
            129,
            53,
            153,
            2,
            218,
            214,
            166,
            47,
            76,
            79
          ]),
          _obfStr(<int>[
            159,
            242,
            179,
            237,
            152,
            110,
            124,
            244,
            101,
            19,
            229,
            31
          ], <int>[
            190,
            167,
            167,
            59,
            176,
            106,
            54,
            178
          ], <int>[
            39,
            247,
            98,
            186,
            84,
            63,
            178,
            61,
            207,
            101,
            17,
            134,
            24,
            55,
            221,
            115
          ]));

      Get.snackbar(
          _obfStr(<int>[
            41,
            109,
            71,
            125,
            28,
            99,
            77,
            76,
            134,
            141,
            252,
            174
          ], <int>[
            113,
            222
          ], <int>[
            178,
            104,
            232,
            26,
            53,
            170,
            200,
            181,
            191,
            159,
            38,
            159,
            131,
            81,
            214,
            107
          ]),
          _obfStr(<int>[
            138,
            88,
            252,
            170,
            222,
            3,
            190,
            140,
            147,
            18,
            157,
            227
          ], <int>[
            177,
            225,
            15,
            228,
            28,
            50,
            97,
            158
          ], <int>[
            210,
            94,
            208,
            90,
            131,
            14,
            248,
            72,
            137,
            245,
            167,
            169,
            18,
            53,
            251,
            84
          ]));
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            199,
            237,
            69,
            147,
            240,
            226,
            83,
            25,
            249,
            0,
            133,
            82
          ], <int>[
            146,
            249
          ], <int>[
            58,
            47,
            116,
            9,
            82,
            124,
            250,
            91,
            36,
            29,
            10,
            118,
            13,
            143,
            86,
            227
          ]),
          '创建视频视图失败: $e');
    }
  }

  Future<void> _mG9AOIJjaSbb() async {
    if (isEngineCreated.value) return;

    try {
      // 申请权限
      await _mqn9HtcwdZ4L();

      // 创建引擎
      ZegoEngineProfile lnmdDdbWIoEL = ZegoEngineProfile(
        appID,
        ZegoScenario.General,
        appSign: appSign,
        enablePlatformView: true,
      );

      await ZegoExpressEngine.createEngineWithProfile(lnmdDdbWIoEL);

      // 设置回调监听
      _mY78TgbxAbgC();

      isEngineCreated.value = true;
      joinRoom();
      connectionStatus.value = _obfStr(<int>[
        226,
        95,
        88,
        255,
        176,
        203,
        110,
        210,
        249,
        19,
        189,
        50
      ], <int>[
        44,
        165,
        20,
        239,
        243
      ], <int>[
        14,
        219,
        103,
        7,
        63,
        150,
        149,
        6,
        245,
        235,
        189,
        241,
        231,
        223,
        123,
        241
      ]);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            60,
            187,
            219,
            99,
            188,
            15,
            80,
            196,
            53,
            50,
            193,
            206
          ], <int>[
            143,
            115
          ], <int>[
            52,
            100,
            112,
            146,
            35,
            192,
            124,
            149,
            12,
            186,
            5,
            152,
            165,
            41,
            245,
            195
          ]),
          '初始化ZEGO引擎失败: $e');
    }
  }

  void _mY78TgbxAbgC() {
    // 房间状态更新
    ZegoExpressEngine.onRoomStateUpdate = (String peCLclc2ynEO,
        ZegoRoomState pql5oI9NcNj,
        int p9tYoEau6vJ,
        Map<String, dynamic> pmz3vmbMv3zab) {
      if (pql5oI9NcNj == ZegoRoomState.Connected) {
        isInRoom.value = true;
        connectionStatus.value = _obfStr(<int>[
          175,
          33,
          167,
          183,
          242,
          38,
          242,
          102,
          122,
          9,
          133,
          233
        ], <int>[
          156,
          39,
          81,
          36,
          174
        ], <int>[
          151,
          254,
          86,
          134,
          230,
          45,
          61,
          54,
          237,
          223,
          30,
          144,
          161,
          115,
          199,
          214
        ]);
      } else if (pql5oI9NcNj == ZegoRoomState.Disconnected) {
        isInRoom.value = false;
        connectionStatus.value = _obfStr(<int>[
          169,
          232,
          94,
          59,
          15,
          205,
          106,
          183,
          64,
          254,
          168,
          234
        ], <int>[
          0,
          152,
          137,
          140,
          164
        ], <int>[
          114,
          197,
          234,
          164,
          49,
          172,
          94,
          128,
          134,
          233,
          60,
          21,
          215,
          250,
          106,
          92
        ]);
      }
    };

    // 房间流更新
    ZegoExpressEngine.onRoomStreamUpdate = (String p744wBb43XBD,
        ZegoUpdateType pivQE0nva5D,
        List<ZegoStream> pw4u47buLCvb,
        Map<String, dynamic> pcA5sLi72BX) {
      if (pivQE0nva5D == ZegoUpdateType.Add) {
        for (ZegoStream stream in pw4u47buLCvb) {
          if (stream.streamID != streamID) {
            playStreamList.add(stream.streamID);
            _mvCm3jKI0Teb(stream.streamID);
          }
        }
      } else if (pivQE0nva5D == ZegoUpdateType.Delete) {
        for (ZegoStream stream in pw4u47buLCvb) {
          playStreamList.remove(stream.streamID);
          _mE1pmrbXkcZE(stream.streamID);
        }
      }
    };

    // 推流状态更新
    ZegoExpressEngine.onPublisherStateUpdate = (String pYuACHbTJiMw,
        ZegoPublisherState pNgyWLbUWUcq,
        int pY5JJoKywub,
        Map<String, dynamic> pR7a55MjnaQ) {
      if (pNgyWLbUWUcq == ZegoPublisherState.Publishing) {
        isPublishing.value = true;
      } else if (pNgyWLbUWUcq == ZegoPublisherState.NoPublish) {
        isPublishing.value = false;
      }
    };

    // 拉流状态更新
    ZegoExpressEngine.onPlayerStateUpdate = (String poAaOqcBZSkbb,
        ZegoPlayerState p5xTrFbbkrQQ,
        int pF7ggbBmWWp,
        Map<String, dynamic> p4TJc7aMk6D) {
      if (p5xTrFbbkrQQ == ZegoPlayerState.Playing) {
        isPlaying.value = true;
      } else if (p5xTrFbbkrQQ == ZegoPlayerState.NoPlay) {
        isPlaying.value = false;
      }
    };
  }

  Future<void> _mqn9HtcwdZ4L() async {
    Map<Permission, PermissionStatus> lh6B02bpTLGbb =
        await [Permission.camera, Permission.microphone].request();

    if (lh6B02bpTLGbb[Permission.camera] != PermissionStatus.granted ||
        lh6B02bpTLGbb[Permission.microphone] != PermissionStatus.granted) {
      throw Exception(_obfStr(<int>[
        205,
        69,
        184,
        107,
        231,
        190,
        205,
        216,
        177,
        220,
        198,
        92
      ], <int>[
        87,
        130,
        107,
        13,
        202,
        60,
        79,
        149,
        249,
        220
      ], <int>[
        228,
        210,
        142,
        71,
        186,
        113,
        147,
        200,
        32,
        102,
        57,
        15,
        166,
        166,
        207,
        117
      ]));
    }
  }

  Future<void> joinRoom() async {
    if (!isEngineCreated.value || isInRoom.value) return;

    isLoading.value = true;
    connectionStatus.value = _obfStr(<int>[
      115,
      108,
      253,
      143,
      111,
      193,
      12,
      121,
      70,
      16,
      94,
      3
    ], <int>[
      120,
      89,
      241,
      182,
      84,
      28,
      229,
      113,
      138
    ], <int>[
      230,
      128,
      186,
      90,
      255,
      148,
      135,
      21,
      119,
      66,
      188,
      31,
      119,
      234,
      25,
      22
    ]);

    try {
      ZegoUser l9OREIQcU8w = ZegoUser.id(userID);
      ZegoRoomConfig lE2hPoGvuGhb = ZegoRoomConfig.defaultConfig();
      lE2hPoGvuGhb.isUserStatusNotify = true;

      await ZegoExpressEngine.instance
          .loginRoom(roomID, l9OREIQcU8w, config: lE2hPoGvuGhb);

      _mmoDqv3daw8();

      // 开始推流
      await _msxJFhbmfrhhb();
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            67,
            17,
            5,
            122,
            61,
            212,
            31,
            31,
            251,
            143,
            171,
            85
          ], <int>[
            210,
            61
          ], <int>[
            36,
            223,
            211,
            68,
            12,
            170,
            107,
            102,
            227,
            163,
            110,
            0,
            98,
            173,
            211,
            204
          ]),
          '加入房间失败: $e');
      connectionStatus.value = _obfStr(<int>[
        209,
        72,
        179,
        199,
        146,
        158,
        239,
        44,
        114,
        9,
        198,
        53
      ], <int>[
        118,
        24,
        76,
        188,
        87,
        57
      ], <int>[
        162,
        250,
        147,
        62,
        125,
        180,
        21,
        225,
        60,
        155,
        41,
        59,
        55,
        75,
        79,
        99
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> leaveRoom() async {
    if (!isInRoom.value) return;

    isLoading.value = true;
    connectionStatus.value = _obfStr(<int>[
      195,
      132,
      220,
      45,
      22,
      129,
      229,
      46,
      169,
      181,
      38,
      150
    ], <int>[
      59,
      178,
      168,
      153,
      196,
      33,
      126,
      192,
      144
    ], <int>[
      41,
      142,
      135,
      26,
      34,
      5,
      249,
      152,
      227,
      212,
      183,
      37,
      207,
      217,
      40,
      187
    ]);

    try {
      // 停止推流
      await _m9yo1gfqE1P();

      // 停止所有拉流
      for (String streamID in playStreamList) {
        await _mE1pmrbXkcZE(streamID);
      }
      playStreamList.clear();

      // 退出房间
      await ZegoExpressEngine.instance.logoutRoom(roomID);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            132,
            89,
            232,
            144,
            216,
            102,
            115,
            32,
            39,
            229,
            234,
            159
          ], <int>[
            185,
            79
          ], <int>[
            202,
            223,
            74,
            126,
            217,
            9,
            123,
            67,
            191,
            150,
            132,
            146,
            62,
            149,
            120,
            57
          ]),
          '离开房间失败: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _msxJFhbmfrhhb() async {
    if (isPublishing.value || previewViewID == null) return;

    try {
      // 开始预览
      ZegoCanvas lJLEpYgDIRc = ZegoCanvas.view(previewViewID!);
      await ZegoExpressEngine.instance.startPreview(canvas: lJLEpYgDIRc);

      // 开始推流
      await ZegoExpressEngine.instance.startPublishingStream(streamID);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            143,
            163,
            138,
            96,
            253,
            120,
            53,
            72,
            115,
            227,
            125,
            241
          ], <int>[
            35,
            191
          ], <int>[
            241,
            115,
            80,
            212,
            82,
            67,
            32,
            56,
            173,
            158,
            29,
            173,
            92,
            169,
            125,
            195
          ]),
          '开始推流失败: $e');
    }
  }

  Future<void> _m9yo1gfqE1P() async {
    if (!isPublishing.value) return;

    try {
      await ZegoExpressEngine.instance.stopPublishingStream();
      await ZegoExpressEngine.instance.stopPreview();
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            71,
            127,
            24,
            219,
            235,
            205,
            51,
            244,
            134,
            230,
            27,
            146
          ], <int>[
            102,
            160
          ], <int>[
            35,
            188,
            18,
            132,
            64,
            40,
            119,
            172,
            122,
            41,
            229,
            78,
            61,
            171,
            210,
            125
          ]),
          '停止推流失败: $e');
    }
  }

  Future<void> _mvCm3jKI0Teb(String p0u6ntbgGD52) async {
    try {
      playViewWidget.value = await ZegoExpressEngine.instance
          .createCanvasView((pTMyxMbmVXcS) async {
        playViewID = pTMyxMbmVXcS;
        ZegoCanvas lQO0pAlRAPfb = ZegoCanvas.view(playViewID!);
        await ZegoExpressEngine.instance
            .startPlayingStream(p0u6ntbgGD52, canvas: lQO0pAlRAPfb);
      });
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            177,
            94,
            70,
            62,
            126,
            8,
            252,
            70,
            100,
            85,
            135,
            14
          ], <int>[
            64,
            6
          ], <int>[
            161,
            72,
            246,
            179,
            18,
            141,
            203,
            34,
            160,
            130,
            103,
            227,
            166,
            156,
            236,
            205
          ]),
          '开始拉流失败: $e');
    }
  }

  Future<void> _mE1pmrbXkcZE(String pgGVVJbfUGCH) async {
    try {
      await ZegoExpressEngine.instance.stopPlayingStream(pgGVVJbfUGCH);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            137,
            131,
            48,
            0,
            95,
            12,
            75,
            196,
            57,
            77,
            173,
            104
          ], <int>[
            207,
            238
          ], <int>[
            77,
            190,
            208,
            220,
            16,
            228,
            100,
            96,
            85,
            110,
            204,
            178,
            114,
            55,
            139,
            151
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
            59,
            201,
            1,
            222,
            188,
            73,
            32,
            62,
            128,
            128,
            118,
            219
          ], <int>[
            167,
            205
          ], <int>[
            63,
            53,
            61,
            218,
            221,
            249,
            192,
            191,
            9,
            209,
            55,
            185,
            128,
            220,
            242,
            224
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
            58,
            183,
            206,
            27,
            218,
            194,
            167,
            119,
            242,
            239,
            243,
            216
          ], <int>[
            28,
            141
          ], <int>[
            169,
            129,
            75,
            175,
            88,
            151,
            3,
            139,
            147,
            59,
            223,
            15,
            203,
            254,
            59,
            97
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
            218,
            241,
            133,
            39,
            85,
            143,
            46,
            209,
            221,
            7,
            64,
            243
          ], <int>[
            132,
            215
          ], <int>[
            146,
            136,
            49,
            165,
            20,
            189,
            243,
            19,
            53,
            45,
            21,
            174,
            253,
            87,
            217,
            138
          ]),
          '切换摄像头失败: $e');
    }
  }

  void _maweAkb9217l() async {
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
