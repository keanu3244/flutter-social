import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zego_express_engine/zego_express_engine.dart';

import '../../services/user_service.dart';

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

class tYV1FccsODAf extends GetxController {
  static const int appID = 456299394;
  static final String appSign = _obfStr(<int>[
    244,
    21,
    143,
    121,
    98,
    166,
    70,
    78,
    78,
    116,
    109,
    92
  ], <int>[
    214,
    8,
    147,
    216,
    215,
    57,
    215,
    43,
    157,
    8,
    79,
    145,
    138,
    105,
    17,
    68,
    151,
    13,
    227,
    110,
    40,
    80,
    54,
    69,
    63,
    62,
    135,
    213,
    251,
    45,
    29,
    233,
    194,
    86,
    254,
    180,
    243,
    109,
    45,
    14,
    246,
    84,
    223,
    178,
    140,
    255,
    186,
    5,
    90,
    179,
    226,
    233,
    114,
    117,
    84,
    46,
    90,
    57,
    117,
    121,
    55,
    217,
    235,
    116
  ], <int>[
    103,
    134,
    76,
    142,
    103,
    236,
    26,
    157,
    29,
    136,
    149,
    167,
    165,
    137,
    152,
    176
  ]);

  final String roomID = _obfStr(<int>[
    243,
    248,
    115,
    139,
    158,
    216,
    28,
    26,
    132,
    33,
    15,
    122
  ], <int>[
    248,
    140,
    230,
    196
  ], <int>[
    189,
    9,
    191,
    207,
    139,
    94,
    23,
    90,
    6,
    76,
    238,
    199,
    57,
    180,
    252,
    64
  ]);
  final String streamID = "main_stream-${tM1PembQ6SFA.to.uid}";
  final String userID = tM1PembQ6SFA.to.uid.toString();

  final RxBool isEngineCreated = false.obs;
  final RxBool isInRoom = false.obs;
  final RxBool isPublishing = false.obs;
  final RxBool isPlaying = false.obs;
  final RxBool isCameraOn = true.obs;
  final RxBool isMicrophoneOn = true.obs;
  final RxBool isLoading = false.obs;
  final RxString connectionStatus = _obfStr(<int>[
    143,
    129,
    91,
    102,
    76,
    156,
    89,
    166,
    24,
    21,
    76,
    46
  ], <int>[
    1,
    6,
    173
  ], <int>[
    47,
    25,
    213,
    245,
    184,
    55,
    23,
    190,
    117,
    237,
    194,
    86,
    108,
    208,
    172,
    224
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
    _mN7sLkbsgSX1();
  }

  @override
  void onClose() {
    _mEXx1MAWnHo();
    super.onClose();
  }

  Future<void> _mhDDFSAOukg() async {
    if (!isEngineCreated.value) {
      Get.snackbar(
          _obfStr(<int>[
            241,
            26,
            228,
            129,
            182,
            231,
            99,
            205,
            192,
            254,
            52,
            82
          ], <int>[
            0,
            109
          ], <int>[
            24,
            107,
            157,
            112,
            27,
            184,
            79,
            35,
            80,
            98,
            160,
            114,
            253,
            171,
            92,
            45
          ]),
          _obfStr(<int>[
            206,
            163,
            116,
            134,
            4,
            70,
            115,
            203,
            125,
            238,
            128,
            194
          ], <int>[
            184,
            45,
            175,
            77,
            6,
            248,
            180,
            182,
            110,
            206,
            25,
            40,
            236,
            217
          ], <int>[
            28,
            10,
            34,
            26,
            96,
            172,
            23,
            76,
            126,
            47,
            134,
            198,
            12,
            127,
            122,
            220
          ]));
      return;
    }

    try {
      // 创建预览视图
      Get.snackbar(
          _obfStr(<int>[
            221,
            94,
            13,
            54,
            227,
            111,
            240,
            95,
            207,
            76,
            113,
            43
          ], <int>[
            124,
            110
          ], <int>[
            106,
            91,
            39,
            161,
            140,
            93,
            108,
            167,
            199,
            224,
            101,
            156,
            126,
            184,
            5,
            137
          ]),
          _obfStr(<int>[
            116,
            65,
            98,
            29,
            66,
            83,
            165,
            145,
            112,
            245,
            8,
            92
          ], <int>[
            63,
            136,
            68,
            99,
            246,
            83,
            187,
            148
          ], <int>[
            182,
            157,
            16,
            219,
            134,
            27,
            66,
            151,
            102,
            216,
            106,
            150,
            218,
            153,
            185,
            104
          ]));
      previewViewWidget.value =
          await ZegoExpressEngine.instance.createCanvasView((p5peJLbBJEpH) {
        previewViewID = p5peJLbBJEpH;
        // Set the preview canvas
        ZegoCanvas lNVwcFbEqRm1 = ZegoCanvas.view(p5peJLbBJEpH);

        // Start preview
        ZegoExpressEngine.instance.startPreview(canvas: lNVwcFbEqRm1);
        Get.snackbar(
            _obfStr(<int>[
              173,
              51,
              8,
              73,
              165,
              68,
              121,
              105,
              189,
              238,
              42,
              25
            ], <int>[
              103,
              237
            ], <int>[
              70,
              194,
              96,
              112,
              40,
              100,
              101,
              154,
              40,
              112,
              78,
              201,
              118,
              124,
              107,
              133
            ]),
            '预览视图ID: $p5peJLbBJEpH');
      });

      // 创建播放视图
      Get.snackbar(
          _obfStr(<int>[
            197,
            150,
            97,
            194,
            202,
            121,
            35,
            100,
            189,
            18,
            177,
            29
          ], <int>[
            96,
            241
          ], <int>[
            162,
            47,
            175,
            174,
            227,
            18,
            131,
            184,
            46,
            185,
            117,
            136,
            13,
            233,
            86,
            80
          ]),
          _obfStr(<int>[
            89,
            152,
            46,
            127,
            16,
            222,
            200,
            242,
            234,
            132,
            142,
            91
          ], <int>[
            14,
            142,
            37,
            127,
            104,
            18,
            240,
            227
          ], <int>[
            40,
            11,
            51,
            134,
            181,
            51,
            40,
            247,
            137,
            190,
            240,
            193,
            233,
            82,
            213,
            212
          ]));

      Get.snackbar(
          _obfStr(<int>[
            99,
            159,
            122,
            51,
            91,
            42,
            84,
            4,
            187,
            66,
            19,
            32
          ], <int>[
            27,
            196
          ], <int>[
            186,
            148,
            217,
            136,
            202,
            53,
            138,
            27,
            168,
            173,
            139,
            113,
            70,
            137,
            48,
            105
          ]),
          _obfStr(<int>[
            153,
            222,
            129,
            123,
            225,
            186,
            202,
            143,
            80,
            78,
            254,
            179
          ], <int>[
            142,
            204,
            129,
            33,
            50,
            249,
            249,
            69
          ], <int>[
            103,
            50,
            99,
            103,
            129,
            122,
            91,
            192,
            9,
            49,
            231,
            51,
            182,
            108,
            84,
            0
          ]));
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            230,
            52,
            58,
            227,
            161,
            31,
            172,
            201,
            17,
            232,
            66,
            58
          ], <int>[
            28,
            61
          ], <int>[
            254,
            155,
            243,
            77,
            93,
            8,
            92,
            23,
            4,
            119,
            145,
            174,
            131,
            132,
            224,
            102
          ]),
          '创建视频视图失败: $e');
    }
  }

  Future<void> _mN7sLkbsgSX1() async {
    if (isEngineCreated.value) return;

    try {
      // 申请权限
      await _mOZpiJbPtRJw();

      // 创建引擎
      ZegoEngineProfile leGUrqpMwKp = ZegoEngineProfile(
        appID,
        ZegoScenario.General,
        appSign: appSign,
        enablePlatformView: true,
      );

      await ZegoExpressEngine.createEngineWithProfile(leGUrqpMwKp);

      // 设置回调监听
      _m4kmlRU3xLfb();

      isEngineCreated.value = true;
      joinRoom();
      connectionStatus.value = _obfStr(<int>[
        243,
        155,
        144,
        82,
        88,
        107,
        161,
        62,
        202,
        194,
        173,
        169
      ], <int>[
        174,
        105,
        232,
        83,
        86
      ], <int>[
        48,
        246,
        71,
        91,
        93,
        160,
        177,
        7,
        147,
        130,
        128,
        163,
        181,
        193,
        100,
        243
      ]);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            133,
            178,
            207,
            132,
            155,
            12,
            11,
            84,
            110,
            238,
            146,
            155
          ], <int>[
            88,
            150
          ], <int>[
            133,
            203,
            240,
            182,
            232,
            20,
            240,
            142,
            36,
            11,
            228,
            222,
            97,
            66,
            208,
            73
          ]),
          '初始化ZEGO引擎失败: $e');
    }
  }

  void _m4kmlRU3xLfb() {
    // 房间状态更新
    ZegoExpressEngine.onRoomStateUpdate = (String pzkwwGbPxwNp,
        ZegoRoomState pBWigW9S5ojb,
        int p9jmLdyOxK,
        Map<String, dynamic> p3t3kmcBTQgH) {
      if (pBWigW9S5ojb == ZegoRoomState.Connected) {
        isInRoom.value = true;
        connectionStatus.value = _obfStr(<int>[
          109,
          15,
          161,
          103,
          158,
          37,
          101,
          129,
          138,
          108,
          233,
          165
        ], <int>[
          86,
          253,
          136,
          142,
          171
        ], <int>[
          93,
          157,
          229,
          60,
          14,
          185,
          229,
          216,
          186,
          186,
          44,
          23,
          1,
          46,
          158,
          238
        ]);
      } else if (pBWigW9S5ojb == ZegoRoomState.Disconnected) {
        isInRoom.value = false;
        connectionStatus.value = _obfStr(<int>[
          88,
          78,
          141,
          154,
          96,
          65,
          128,
          36,
          107,
          120,
          218,
          169
        ], <int>[
          184,
          159,
          113,
          117,
          152
        ], <int>[
          152,
          126,
          33,
          34,
          228,
          88,
          162,
          134,
          198,
          187,
          192,
          18,
          91,
          144,
          121,
          200
        ]);
      }
    };

    // 房间流更新
    ZegoExpressEngine.onRoomStreamUpdate = (String pXtTktbRqHoP,
        ZegoUpdateType pJmdKrmnwCp,
        List<ZegoStream> p58ATSb8CQu1,
        Map<String, dynamic> pJGIjrBbB2g) {
      if (pJmdKrmnwCp == ZegoUpdateType.Add) {
        for (ZegoStream stream in p58ATSb8CQu1) {
          if (stream.streamID != streamID) {
            playStreamList.add(stream.streamID);
            _mFinVrClpqO(stream.streamID);
          }
        }
      } else if (pJmdKrmnwCp == ZegoUpdateType.Delete) {
        for (ZegoStream stream in p58ATSb8CQu1) {
          playStreamList.remove(stream.streamID);
          _mFEdi2bTTiSF(stream.streamID);
        }
      }
    };

    // 推流状态更新
    ZegoExpressEngine.onPublisherStateUpdate = (String pK5Gi7bOHgXq,
        ZegoPublisherState pVezGlciY7vz,
        int pxszXeb9uMfU,
        Map<String, dynamic> poibRj1AxNA) {
      if (pVezGlciY7vz == ZegoPublisherState.Publishing) {
        isPublishing.value = true;
      } else if (pVezGlciY7vz == ZegoPublisherState.NoPublish) {
        isPublishing.value = false;
      }
    };

    // 拉流状态更新
    ZegoExpressEngine.onPlayerStateUpdate = (String pBsqu1bn81idb,
        ZegoPlayerState poycWscQrtvU,
        int poV2pdbiPJCM,
        Map<String, dynamic> pWM6KfbEmcHN) {
      if (poycWscQrtvU == ZegoPlayerState.Playing) {
        isPlaying.value = true;
      } else if (poycWscQrtvU == ZegoPlayerState.NoPlay) {
        isPlaying.value = false;
      }
    };
  }

  Future<void> _mOZpiJbPtRJw() async {
    Map<Permission, PermissionStatus> lxYJCBbdwiOgb =
        await [Permission.camera, Permission.microphone].request();

    if (lxYJCBbdwiOgb[Permission.camera] != PermissionStatus.granted ||
        lxYJCBbdwiOgb[Permission.microphone] != PermissionStatus.granted) {
      throw Exception(_obfStr(<int>[
        230,
        238,
        147,
        28,
        46,
        209,
        236,
        13,
        81,
        164,
        2,
        194
      ], <int>[
        93,
        254,
        69,
        91,
        210,
        37,
        102,
        57,
        120,
        0
      ], <int>[
        103,
        247,
        168,
        42,
        17,
        169,
        69,
        157,
        9,
        85,
        64,
        190,
        78,
        141,
        38,
        253
      ]));
    }
  }

  Future<void> joinRoom() async {
    if (!isEngineCreated.value || isInRoom.value) return;

    isLoading.value = true;
    connectionStatus.value = _obfStr(<int>[
      66,
      54,
      206,
      54,
      128,
      195,
      82,
      15,
      108,
      87,
      208,
      139
    ], <int>[
      147,
      13,
      115,
      67,
      250,
      251,
      167,
      176,
      121
    ], <int>[
      55,
      236,
      86,
      8,
      103,
      134,
      191,
      67,
      193,
      20,
      73,
      196,
      234,
      213,
      164,
      152
    ]);

    try {
      ZegoUser lVdD2Lh01hO = ZegoUser.id(userID);
      ZegoRoomConfig lDwLkRc0Ul1 = ZegoRoomConfig.defaultConfig();
      lDwLkRc0Ul1.isUserStatusNotify = true;

      await ZegoExpressEngine.instance
          .loginRoom(roomID, lVdD2Lh01hO, config: lDwLkRc0Ul1);

      _mhDDFSAOukg();

      // 开始推流
      await _mvdWgdiTgTo();
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            154,
            249,
            63,
            0,
            191,
            64,
            119,
            27,
            168,
            174,
            252,
            75
          ], <int>[
            158,
            101
          ], <int>[
            0,
            74,
            51,
            151,
            238,
            237,
            83,
            97,
            58,
            143,
            117,
            221,
            147,
            144,
            88,
            97
          ]),
          '加入房间失败: $e');
      connectionStatus.value = _obfStr(<int>[
        113,
        159,
        171,
        226,
        219,
        59,
        151,
        97,
        231,
        146,
        241,
        148
      ], <int>[
        165,
        167,
        43,
        69,
        123,
        175
      ], <int>[
        91,
        145,
        103,
        183,
        232,
        69,
        98,
        20,
        110,
        82,
        225,
        32,
        70,
        193,
        222,
        5
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> leaveRoom() async {
    if (!isInRoom.value) return;

    isLoading.value = true;
    connectionStatus.value = _obfStr(<int>[
      152,
      158,
      209,
      51,
      3,
      163,
      71,
      203,
      223,
      62,
      146,
      15
    ], <int>[
      50,
      209,
      164,
      227,
      20,
      170,
      156,
      155,
      159
    ], <int>[
      38,
      244,
      120,
      60,
      80,
      158,
      117,
      193,
      208,
      36,
      96,
      73,
      250,
      127,
      43,
      150
    ]);

    try {
      // 停止推流
      await _m0Ue7dFE5cF();

      // 停止所有拉流
      for (String streamID in playStreamList) {
        await _mFEdi2bTTiSF(streamID);
      }
      playStreamList.clear();

      // 退出房间
      await ZegoExpressEngine.instance.logoutRoom(roomID);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            212,
            186,
            110,
            29,
            77,
            43,
            210,
            191,
            174,
            70,
            4,
            175
          ], <int>[
            203,
            246
          ], <int>[
            232,
            60,
            89,
            185,
            222,
            243,
            213,
            103,
            209,
            68,
            3,
            129,
            156,
            185,
            44,
            210
          ]),
          '离开房间失败: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _mvdWgdiTgTo() async {
    if (isPublishing.value || previewViewID == null) return;

    try {
      // 开始预览
      ZegoCanvas l6iA5UwIKRO = ZegoCanvas.view(previewViewID!);
      await ZegoExpressEngine.instance.startPreview(canvas: l6iA5UwIKRO);

      // 开始推流
      await ZegoExpressEngine.instance.startPublishingStream(streamID);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            154,
            146,
            154,
            30,
            5,
            169,
            87,
            12,
            4,
            240,
            206,
            132
          ], <int>[
            133,
            242
          ], <int>[
            112,
            32,
            143,
            205,
            158,
            208,
            2,
            44,
            206,
            45,
            195,
            140,
            181,
            22,
            167,
            195
          ]),
          '开始推流失败: $e');
    }
  }

  Future<void> _m0Ue7dFE5cF() async {
    if (!isPublishing.value) return;

    try {
      await ZegoExpressEngine.instance.stopPublishingStream();
      await ZegoExpressEngine.instance.stopPreview();
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            56,
            251,
            51,
            222,
            129,
            254,
            163,
            206,
            58,
            224,
            41,
            141
          ], <int>[
            70,
            30
          ], <int>[
            159,
            20,
            137,
            227,
            93,
            196,
            46,
            218,
            115,
            230,
            192,
            167,
            44,
            98,
            37,
            237
          ]),
          '停止推流失败: $e');
    }
  }

  Future<void> _mFinVrClpqO(String pvo9BrcrQ22Y) async {
    try {
      playViewWidget.value = await ZegoExpressEngine.instance
          .createCanvasView((p3HXX1bvpAkn) async {
        playViewID = p3HXX1bvpAkn;
        ZegoCanvas l452PibxCaz6 = ZegoCanvas.view(playViewID!);
        await ZegoExpressEngine.instance
            .startPlayingStream(pvo9BrcrQ22Y, canvas: l452PibxCaz6);
      });
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            198,
            170,
            172,
            204,
            149,
            233,
            237,
            134,
            199,
            63,
            88,
            59
          ], <int>[
            228,
            217
          ], <int>[
            130,
            169,
            192,
            243,
            159,
            193,
            229,
            45,
            86,
            113,
            25,
            39,
            125,
            37,
            206,
            35
          ]),
          '开始拉流失败: $e');
    }
  }

  Future<void> _mFEdi2bTTiSF(String p6Zrmsbh4hqC) async {
    try {
      await ZegoExpressEngine.instance.stopPlayingStream(p6Zrmsbh4hqC);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            139,
            138,
            73,
            190,
            124,
            27,
            42,
            98,
            252,
            186,
            237,
            250
          ], <int>[
            114,
            147
          ], <int>[
            190,
            115,
            127,
            113,
            170,
            14,
            180,
            5,
            251,
            120,
            64,
            215,
            86,
            213,
            77,
            62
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
            251,
            162,
            217,
            226,
            130,
            125,
            198,
            53,
            126,
            109,
            240,
            242
          ], <int>[
            10,
            168
          ], <int>[
            156,
            36,
            183,
            61,
            27,
            177,
            154,
            51,
            131,
            153,
            234,
            211,
            8,
            219,
            156,
            140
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
            124,
            130,
            3,
            254,
            135,
            120,
            87,
            178,
            145,
            64,
            255,
            76
          ], <int>[
            19,
            151
          ], <int>[
            97,
            108,
            87,
            110,
            114,
            134,
            227,
            252,
            85,
            31,
            6,
            116,
            24,
            85,
            234,
            40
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
            74,
            242,
            39,
            153,
            29,
            95,
            67,
            1,
            189,
            202,
            135,
            22
          ], <int>[
            200,
            88
          ], <int>[
            223,
            137,
            148,
            104,
            236,
            64,
            56,
            179,
            67,
            15,
            255,
            223,
            48,
            200,
            142,
            201
          ]),
          '切换摄像头失败: $e');
    }
  }

  void _mEXx1MAWnHo() async {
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
