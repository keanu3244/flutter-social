import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zego_express_engine/zego_express_engine.dart';

import '../../services/user_service.dart';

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

class tFGcO1bP67vA extends GetxController {
  static const int appID = 456299394;
  static final String appSign = _obfStr(<int>[
    163,
    160,
    240,
    114,
    239,
    20,
    148,
    43,
    172,
    75,
    32,
    136
  ], <int>[
    16,
    96,
    162,
    226,
    226,
    207,
    160,
    51,
    229,
    128,
    42,
    188,
    33,
    201,
    17,
    70,
    139,
    239,
    126,
    141,
    231,
    38,
    117,
    182,
    4,
    174,
    125,
    195,
    137,
    198,
    201,
    230,
    194,
    13,
    252,
    220,
    43,
    140,
    173,
    230,
    122,
    200,
    68,
    20,
    57,
    103,
    172,
    206,
    47,
    166,
    36,
    0,
    83,
    167,
    252,
    60,
    16,
    246,
    28,
    198,
    41,
    47,
    124,
    183
  ], <int>[
    62,
    241,
    98,
    20,
    15,
    59,
    124,
    181,
    192,
    195,
    161,
    63,
    217,
    112,
    122,
    93
  ]);

  final String roomID = _obfStr(<int>[
    109,
    222,
    134,
    113,
    73,
    92,
    30,
    136,
    109,
    200,
    6,
    243
  ], <int>[
    190,
    95,
    181,
    101
  ], <int>[
    182,
    249,
    218,
    130,
    159,
    85,
    64,
    3,
    10,
    158,
    115,
    191,
    253,
    79,
    51,
    50
  ]);
  final String streamID = "main_stream-${tGzFj3bvSc8k.to.uid}";
  final String userID = tGzFj3bvSc8k.to.uid.toString();

  final RxBool isEngineCreated = false.obs;
  final RxBool isInRoom = false.obs;
  final RxBool isPublishing = false.obs;
  final RxBool isPlaying = false.obs;
  final RxBool isCameraOn = true.obs;
  final RxBool isMicrophoneOn = true.obs;
  final RxBool isLoading = false.obs;
  final RxString connectionStatus = _obfStr(<int>[
    103,
    52,
    158,
    187,
    230,
    58,
    254,
    213,
    54,
    22,
    124,
    25
  ], <int>[
    213,
    214,
    67
  ], <int>[
    99,
    21,
    6,
    186,
    153,
    180,
    216,
    197,
    247,
    243,
    187,
    76,
    215,
    156,
    213,
    134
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
    _mM8yz6aPTKW();
  }

  @override
  void onClose() {
    _mkqC5cQuG03();
    super.onClose();
  }

  Future<void> _mtJNAuMJ1DL() async {
    if (!isEngineCreated.value) {
      Get.snackbar(
          _obfStr(<int>[
            147,
            130,
            255,
            84,
            245,
            36,
            27,
            142,
            195,
            60,
            149,
            98
          ], <int>[
            139,
            140
          ], <int>[
            48,
            165,
            186,
            3,
            95,
            46,
            114,
            221,
            140,
            205,
            251,
            38,
            123,
            162,
            211,
            66
          ]),
          _obfStr(<int>[
            245,
            56,
            1,
            144,
            126,
            85,
            97,
            109,
            12,
            229,
            115,
            242
          ], <int>[
            68,
            210,
            33,
            105,
            167,
            218,
            133,
            247,
            231,
            92,
            214,
            33,
            45,
            73
          ], <int>[
            247,
            233,
            127,
            127,
            124,
            160,
            155,
            188,
            47,
            153,
            242,
            81,
            205,
            114,
            156,
            216
          ]));
      return;
    }

    try {
      // 创建预览视图
      Get.snackbar(
          _obfStr(<int>[
            10,
            250,
            193,
            248,
            48,
            29,
            202,
            77,
            68,
            249,
            73,
            138
          ], <int>[
            220,
            179
          ], <int>[
            173,
            178,
            40,
            170,
            11,
            72,
            103,
            216,
            184,
            242,
            234,
            177,
            87,
            31,
            208,
            130
          ]),
          _obfStr(<int>[
            211,
            181,
            65,
            182,
            32,
            117,
            131,
            210,
            21,
            201,
            133,
            99
          ], <int>[
            75,
            250,
            89,
            178,
            159,
            137,
            225,
            220
          ], <int>[
            202,
            54,
            5,
            111,
            67,
            43,
            25,
            92,
            151,
            122,
            237,
            30,
            201,
            40,
            46,
            183
          ]));
      previewViewWidget.value =
          await ZegoExpressEngine.instance.createCanvasView((pbyHzZbVkrCv) {
        previewViewID = pbyHzZbVkrCv;
        // Set the preview canvas
        ZegoCanvas lQGCX1b6eqvT = ZegoCanvas.view(pbyHzZbVkrCv);

        // Start preview
        ZegoExpressEngine.instance.startPreview(canvas: lQGCX1b6eqvT);
        Get.snackbar(
            _obfStr(<int>[
              247,
              29,
              206,
              163,
              67,
              87,
              107,
              168,
              118,
              188,
              212,
              60
            ], <int>[
              50,
              86
            ], <int>[
              228,
              122,
              127,
              37,
              115,
              26,
              103,
              48,
              85,
              66,
              33,
              203,
              53,
              118,
              141,
              104
            ]),
            '预览视图ID: $pbyHzZbVkrCv');
      });

      // 创建播放视图
      Get.snackbar(
          _obfStr(<int>[
            64,
            249,
            126,
            19,
            58,
            171,
            163,
            187,
            175,
            209,
            88,
            219
          ], <int>[
            111,
            242
          ], <int>[
            169,
            105,
            22,
            215,
            52,
            19,
            224,
            4,
            158,
            194,
            251,
            239,
            216,
            205,
            174,
            151
          ]),
          _obfStr(<int>[
            254,
            186,
            181,
            75,
            86,
            90,
            114,
            179,
            102,
            34,
            126,
            83
          ], <int>[
            113,
            104,
            150,
            210,
            62,
            81,
            65,
            1
          ], <int>[
            14,
            11,
            29,
            206,
            235,
            223,
            146,
            246,
            38,
            194,
            201,
            234,
            106,
            199,
            239,
            86
          ]));

      Get.snackbar(
          _obfStr(<int>[
            209,
            144,
            109,
            134,
            49,
            206,
            27,
            114,
            203,
            156,
            45,
            176
          ], <int>[
            197,
            164
          ], <int>[
            115,
            16,
            45,
            55,
            54,
            122,
            198,
            111,
            172,
            19,
            203,
            33,
            185,
            24,
            28,
            122
          ]),
          _obfStr(<int>[
            187,
            122,
            21,
            159,
            156,
            191,
            150,
            190,
            206,
            179,
            77,
            232
          ], <int>[
            1,
            103,
            104,
            4,
            62,
            88,
            106,
            45
          ], <int>[
            155,
            158,
            191,
            139,
            189,
            240,
            199,
            30,
            26,
            93,
            5,
            160,
            190,
            225,
            25,
            145
          ]));
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            119,
            151,
            12,
            111,
            50,
            18,
            102,
            166,
            2,
            246,
            37,
            192
          ], <int>[
            111,
            146
          ], <int>[
            246,
            252,
            100,
            29,
            92,
            238,
            87,
            137,
            55,
            45,
            67,
            108,
            243,
            171,
            156,
            129
          ]),
          '创建视频视图失败: $e');
    }
  }

  Future<void> _mM8yz6aPTKW() async {
    if (isEngineCreated.value) return;

    try {
      // 申请权限
      await _mhO439bydq2S();

      // 创建引擎
      ZegoEngineProfile l4yN5POsAJgb = ZegoEngineProfile(
        appID,
        ZegoScenario.General,
        appSign: appSign,
        enablePlatformView: true,
      );

      await ZegoExpressEngine.createEngineWithProfile(l4yN5POsAJgb);

      // 设置回调监听
      _mkd92eb5jSZI();

      isEngineCreated.value = true;
      joinRoom();
      connectionStatus.value = _obfStr(<int>[
        61,
        168,
        186,
        8,
        210,
        173,
        56,
        162,
        15,
        100,
        233,
        241
      ], <int>[
        205,
        134,
        249,
        217,
        14
      ], <int>[
        181,
        189,
        233,
        15,
        208,
        77,
        50,
        180,
        207,
        219,
        40,
        223,
        223,
        121,
        199,
        209
      ]);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            65,
            19,
            2,
            86,
            105,
            119,
            39,
            117,
            97,
            182,
            104,
            252
          ], <int>[
            250,
            120
          ], <int>[
            11,
            252,
            130,
            205,
            185,
            136,
            204,
            88,
            90,
            34,
            157,
            248,
            164,
            109,
            79,
            228
          ]),
          '初始化ZEGO引擎失败: $e');
    }
  }

  void _mkd92eb5jSZI() {
    // 房间状态更新
    ZegoExpressEngine.onRoomStateUpdate = (String pxiONPbRfeXd,
        ZegoRoomState pKjP6xVPO1cb,
        int pYeZtvhU7lj,
        Map<String, dynamic> pOKgWbcUBtoG) {
      if (pKjP6xVPO1cb == ZegoRoomState.Connected) {
        isInRoom.value = true;
        connectionStatus.value = _obfStr(<int>[
          128,
          152,
          90,
          32,
          212,
          49,
          226,
          159,
          156,
          143,
          207,
          245
        ], <int>[
          124,
          243,
          113,
          224,
          239
        ], <int>[
          71,
          123,
          41,
          3,
          173,
          100,
          242,
          234,
          53,
          175,
          199,
          148,
          116,
          172,
          17,
          235
        ]);
      } else if (pKjP6xVPO1cb == ZegoRoomState.Disconnected) {
        isInRoom.value = false;
        connectionStatus.value = _obfStr(<int>[
          68,
          161,
          7,
          38,
          181,
          229,
          57,
          221,
          101,
          39,
          152,
          138
        ], <int>[
          34,
          100,
          33,
          140,
          104
        ], <int>[
          76,
          32,
          172,
          57,
          198,
          20,
          166,
          199,
          189,
          176,
          19,
          22,
          90,
          220,
          247,
          45
        ]);
      }
    };

    // 房间流更新
    ZegoExpressEngine.onRoomStreamUpdate = (String pBJDAIbqhHYu,
        ZegoUpdateType pcDHXdbsjvBf,
        List<ZegoStream> pE7flsckCgN,
        Map<String, dynamic> pjCc2WH4C2B) {
      if (pcDHXdbsjvBf == ZegoUpdateType.Add) {
        for (ZegoStream stream in pE7flsckCgN) {
          if (stream.streamID != streamID) {
            playStreamList.add(stream.streamID);
            _mNWBepaNWqJ(stream.streamID);
          }
        }
      } else if (pcDHXdbsjvBf == ZegoUpdateType.Delete) {
        for (ZegoStream stream in pE7flsckCgN) {
          playStreamList.remove(stream.streamID);
          _mU5qWLbugv6hb(stream.streamID);
        }
      }
    };

    // 推流状态更新
    ZegoExpressEngine.onPublisherStateUpdate = (String pyJEIwbWvbk4,
        ZegoPublisherState pveli5bDTxWQ,
        int phBmz0ahjrn,
        Map<String, dynamic> pIOAWebfUhF9) {
      if (pveli5bDTxWQ == ZegoPublisherState.Publishing) {
        isPublishing.value = true;
      } else if (pveli5bDTxWQ == ZegoPublisherState.NoPublish) {
        isPublishing.value = false;
      }
    };

    // 拉流状态更新
    ZegoExpressEngine.onPlayerStateUpdate = (String pGFplVbgrNFG,
        ZegoPlayerState pWU7FSb9V5Ai,
        int p7Vq7fREDu3,
        Map<String, dynamic> pjfwynBs0R4) {
      if (pWU7FSb9V5Ai == ZegoPlayerState.Playing) {
        isPlaying.value = true;
      } else if (pWU7FSb9V5Ai == ZegoPlayerState.NoPlay) {
        isPlaying.value = false;
      }
    };
  }

  Future<void> _mhO439bydq2S() async {
    Map<Permission, PermissionStatus> lzA8N3bPpyqB =
        await [Permission.camera, Permission.microphone].request();

    if (lzA8N3bPpyqB[Permission.camera] != PermissionStatus.granted ||
        lzA8N3bPpyqB[Permission.microphone] != PermissionStatus.granted) {
      throw Exception(_obfStr(<int>[
        230,
        215,
        96,
        182,
        129,
        202,
        143,
        46,
        141,
        59,
        73,
        64
      ], <int>[
        23,
        152,
        88,
        238,
        186,
        24,
        65,
        159,
        155,
        122
      ], <int>[
        61,
        147,
        204,
        209,
        139,
        52,
        45,
        153,
        13,
        225,
        238,
        76,
        91,
        78,
        22,
        13
      ]));
    }
  }

  Future<void> joinRoom() async {
    if (!isEngineCreated.value || isInRoom.value) return;

    isLoading.value = true;
    connectionStatus.value = _obfStr(<int>[
      95,
      103,
      145,
      3,
      152,
      35,
      252,
      28,
      184,
      248,
      23,
      254
    ], <int>[
      229,
      163,
      209,
      88,
      100,
      246,
      173,
      239,
      251
    ], <int>[
      114,
      38,
      9,
      135,
      189,
      102,
      187,
      186,
      19,
      33,
      72,
      171,
      254,
      165,
      228,
      179
    ]);

    try {
      ZegoUser l34YDJHiyut = ZegoUser.id(userID);
      ZegoRoomConfig lKMZBV6F1u2 = ZegoRoomConfig.defaultConfig();
      lKMZBV6F1u2.isUserStatusNotify = true;

      await ZegoExpressEngine.instance
          .loginRoom(roomID, l34YDJHiyut, config: lKMZBV6F1u2);

      _mtJNAuMJ1DL();

      // 开始推流
      await _mvndXNEHvVh();
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            255,
            18,
            26,
            180,
            228,
            174,
            228,
            139,
            228,
            40,
            71,
            69
          ], <int>[
            31,
            199
          ], <int>[
            71,
            103,
            26,
            148,
            187,
            204,
            74,
            45,
            216,
            88,
            203,
            15,
            233,
            1,
            158,
            89
          ]),
          '加入房间失败: $e');
      connectionStatus.value = _obfStr(<int>[
        152,
        6,
        53,
        66,
        124,
        194,
        255,
        129,
        168,
        130,
        129,
        138
      ], <int>[
        44,
        120,
        2,
        80,
        225,
        228
      ], <int>[
        90,
        232,
        80,
        161,
        176,
        25,
        234,
        61,
        164,
        110,
        245,
        29,
        21,
        16,
        248,
        1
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
      57,
      61,
      63,
      255,
      126,
      98,
      86,
      60,
      91,
      106,
      159
    ], <int>[
      188,
      152,
      95,
      213,
      21,
      63,
      115,
      113,
      73
    ], <int>[
      251,
      61,
      109,
      224,
      152,
      199,
      12,
      47,
      193,
      176,
      236,
      236,
      74,
      102,
      214,
      188
    ]);

    try {
      // 停止推流
      await _muTeKq3q7hC();

      // 停止所有拉流
      for (String streamID in playStreamList) {
        await _mU5qWLbugv6hb(streamID);
      }
      playStreamList.clear();

      // 退出房间
      await ZegoExpressEngine.instance.logoutRoom(roomID);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            78,
            19,
            225,
            144,
            85,
            100,
            241,
            120,
            129,
            69,
            30,
            0
          ], <int>[
            60,
            12
          ], <int>[
            104,
            230,
            212,
            120,
            83,
            142,
            219,
            236,
            110,
            31,
            34,
            5,
            167,
            30,
            220,
            184
          ]),
          '离开房间失败: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _mvndXNEHvVh() async {
    if (isPublishing.value || previewViewID == null) return;

    try {
      // 开始预览
      ZegoCanvas lwWR6nO3yhD = ZegoCanvas.view(previewViewID!);
      await ZegoExpressEngine.instance.startPreview(canvas: lwWR6nO3yhD);

      // 开始推流
      await ZegoExpressEngine.instance.startPublishingStream(streamID);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            193,
            11,
            18,
            6,
            165,
            169,
            113,
            75,
            51,
            0,
            19,
            223
          ], <int>[
            185,
            81
          ], <int>[
            69,
            131,
            208,
            42,
            212,
            221,
            232,
            224,
            245,
            181,
            239,
            131,
            5,
            155,
            162,
            148
          ]),
          '开始推流失败: $e');
    }
  }

  Future<void> _muTeKq3q7hC() async {
    if (!isPublishing.value) return;

    try {
      await ZegoExpressEngine.instance.stopPublishingStream();
      await ZegoExpressEngine.instance.stopPreview();
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            0,
            174,
            125,
            230,
            119,
            141,
            242,
            114,
            99,
            60,
            32,
            152
          ], <int>[
            118,
            251
          ], <int>[
            1,
            10,
            192,
            108,
            201,
            87,
            120,
            243,
            76,
            115,
            45,
            41,
            23,
            97,
            118,
            115
          ]),
          '停止推流失败: $e');
    }
  }

  Future<void> _mNWBepaNWqJ(String ptb6fub7WbjD) async {
    try {
      playViewWidget.value = await ZegoExpressEngine.instance
          .createCanvasView((plIVuybHjqSbb) async {
        playViewID = plIVuybHjqSbb;
        ZegoCanvas lADyBJ9tMukb = ZegoCanvas.view(playViewID!);
        await ZegoExpressEngine.instance
            .startPlayingStream(ptb6fub7WbjD, canvas: lADyBJ9tMukb);
      });
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            162,
            141,
            39,
            15,
            57,
            127,
            108,
            237,
            71,
            144,
            8,
            246
          ], <int>[
            253,
            248
          ], <int>[
            94,
            71,
            131,
            37,
            206,
            67,
            29,
            221,
            136,
            125,
            230,
            186,
            81,
            163,
            140,
            60
          ]),
          '开始拉流失败: $e');
    }
  }

  Future<void> _mU5qWLbugv6hb(String pWa48pc18bNbb) async {
    try {
      await ZegoExpressEngine.instance.stopPlayingStream(pWa48pc18bNbb);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            169,
            38,
            92,
            89,
            169,
            238,
            73,
            11,
            147,
            210,
            1,
            160
          ], <int>[
            120,
            179
          ], <int>[
            105,
            72,
            173,
            39,
            53,
            202,
            134,
            2,
            99,
            104,
            133,
            21,
            38,
            245,
            189,
            226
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
            186,
            3,
            182,
            252,
            17,
            51,
            144,
            206,
            57,
            168,
            234,
            156
          ], <int>[
            13,
            244
          ], <int>[
            122,
            74,
            51,
            30,
            230,
            54,
            73,
            91,
            154,
            242,
            108,
            79,
            136,
            20,
            167,
            189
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
            106,
            21,
            110,
            165,
            227,
            142,
            115,
            227,
            89,
            193,
            1,
            21
          ], <int>[
            17,
            124
          ], <int>[
            36,
            101,
            142,
            55,
            112,
            94,
            187,
            220,
            229,
            105,
            38,
            207,
            115,
            235,
            18,
            31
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
            90,
            41,
            208,
            91,
            36,
            202,
            112,
            154,
            39,
            235,
            11,
            37
          ], <int>[
            206,
            77
          ], <int>[
            252,
            3,
            140,
            46,
            163,
            139,
            11,
            202,
            179,
            233,
            178,
            134,
            15,
            8,
            204,
            134
          ]),
          '切换摄像头失败: $e');
    }
  }

  void _mkqC5cQuG03() async {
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
