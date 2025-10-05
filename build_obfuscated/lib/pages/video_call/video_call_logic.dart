import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zego_express_engine/zego_express_engine.dart';

import '../../services/user_service.dart';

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

class taKDHmcsZqnp extends GetxController {
  static const int appID = 456299394;
  static final String appSign = _obfStr(<int>[
    33,
    6,
    124,
    187,
    130,
    193,
    47,
    46,
    41,
    170,
    115,
    64
  ], <int>[
    227,
    136,
    223,
    6,
    41,
    141,
    132,
    108,
    37,
    70,
    130,
    11,
    219,
    20,
    6,
    0,
    253,
    143,
    34,
    72,
    243,
    249,
    139,
    19,
    208,
    183,
    176,
    197,
    205,
    196,
    103,
    166,
    72,
    78,
    153,
    152,
    208,
    202,
    209,
    23,
    254,
    223,
    91,
    17,
    253,
    142,
    118,
    172,
    252,
    141,
    21,
    212,
    49,
    112,
    240,
    60,
    249,
    120,
    81,
    156,
    41,
    250,
    94,
    214
  ], <int>[
    232,
    18,
    225,
    178,
    31,
    69,
    65,
    218,
    254,
    109,
    31,
    121,
    112,
    98,
    77,
    239
  ]);

  final String roomID = _obfStr(<int>[
    71,
    3,
    48,
    24,
    68,
    255,
    96,
    91,
    179,
    163,
    26,
    122
  ], <int>[
    187,
    11,
    72,
    250
  ], <int>[
    168,
    141,
    25,
    10,
    213,
    27,
    27,
    249,
    178,
    212,
    102,
    44,
    115,
    152,
    116,
    69
  ]);
  final String streamID = "main_stream-${tBx8KGbOZXjG.to.uid}";
  final String userID = tBx8KGbOZXjG.to.uid.toString();

  final RxBool isEngineCreated = false.obs;
  final RxBool isInRoom = false.obs;
  final RxBool isPublishing = false.obs;
  final RxBool isPlaying = false.obs;
  final RxBool isCameraOn = true.obs;
  final RxBool isMicrophoneOn = true.obs;
  final RxBool isLoading = false.obs;
  final RxString connectionStatus = _obfStr(<int>[
    36,
    123,
    214,
    193,
    76,
    173,
    70,
    134,
    56,
    104,
    187,
    13
  ], <int>[
    254,
    31,
    2
  ], <int>[
    98,
    24,
    142,
    10,
    172,
    204,
    28,
    129,
    0,
    2,
    138,
    162,
    151,
    182,
    71,
    119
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
    _mJ7FSWDGmyC();
  }

  @override
  void onClose() {
    _moIFu9t10mcb();
    super.onClose();
  }

  Future<void> _mVJo4jLf7fJ() async {
    if (!isEngineCreated.value) {
      Get.snackbar(
          _obfStr(<int>[
            232,
            179,
            200,
            114,
            19,
            160,
            197,
            91,
            128,
            9,
            136,
            144
          ], <int>[
            49,
            19
          ], <int>[
            161,
            168,
            240,
            106,
            227,
            178,
            125,
            76,
            164,
            116,
            59,
            193,
            211,
            158,
            89,
            149
          ]),
          _obfStr(<int>[
            110,
            171,
            23,
            116,
            252,
            36,
            123,
            224,
            206,
            29,
            26,
            88
          ], <int>[
            208,
            222,
            186,
            101,
            160,
            127,
            219,
            201,
            21,
            14,
            9,
            249,
            85,
            36
          ], <int>[
            159,
            152,
            170,
            200,
            70,
            166,
            104,
            6,
            100,
            255,
            241,
            149,
            161,
            220,
            137,
            113
          ]));
      return;
    }

    try {
      // 创建预览视图
      Get.snackbar(
          _obfStr(<int>[
            131,
            66,
            139,
            200,
            226,
            201,
            22,
            19,
            97,
            246,
            106,
            153
          ], <int>[
            229,
            212
          ], <int>[
            104,
            32,
            62,
            176,
            156,
            210,
            218,
            133,
            183,
            49,
            11,
            154,
            37,
            33,
            128,
            243
          ]),
          _obfStr(<int>[
            249,
            114,
            26,
            195,
            112,
            9,
            99,
            234,
            58,
            52,
            227,
            73
          ], <int>[
            228,
            43,
            169,
            72,
            145,
            232,
            203,
            66
          ], <int>[
            46,
            196,
            255,
            254,
            168,
            124,
            208,
            32,
            160,
            101,
            251,
            57,
            21,
            189,
            28,
            255
          ]));
      previewViewWidget.value =
          await ZegoExpressEngine.instance.createCanvasView((pzcPEMb9qOM6) {
        previewViewID = pzcPEMb9qOM6;
        // Set the preview canvas
        ZegoCanvas lbxKZtb5XP7A = ZegoCanvas.view(pzcPEMb9qOM6);

        // Start preview
        ZegoExpressEngine.instance.startPreview(canvas: lbxKZtb5XP7A);
        Get.snackbar(
            _obfStr(<int>[
              80,
              158,
              37,
              215,
              69,
              107,
              255,
              162,
              129,
              191,
              226,
              59
            ], <int>[
              16,
              6
            ], <int>[
              79,
              60,
              87,
              61,
              115,
              60,
              53,
              214,
              247,
              156,
              239,
              112,
              103,
              251,
              143,
              101
            ]),
            '预览视图ID: $pzcPEMb9qOM6');
      });

      // 创建播放视图
      Get.snackbar(
          _obfStr(<int>[
            207,
            75,
            136,
            97,
            54,
            37,
            178,
            145,
            128,
            60,
            182,
            193
          ], <int>[
            203,
            193
          ], <int>[
            124,
            176,
            61,
            176,
            191,
            60,
            209,
            23,
            173,
            1,
            144,
            123,
            20,
            132,
            131,
            157
          ]),
          _obfStr(<int>[
            26,
            209,
            9,
            40,
            131,
            192,
            181,
            178,
            234,
            32,
            6,
            16
          ], <int>[
            15,
            247,
            252,
            194,
            193,
            55,
            37,
            33
          ], <int>[
            208,
            167,
            214,
            32,
            160,
            196,
            216,
            231,
            37,
            156,
            199,
            140,
            187,
            156,
            84,
            239
          ]));

      Get.snackbar(
          _obfStr(<int>[
            57,
            165,
            133,
            93,
            133,
            178,
            179,
            93,
            43,
            79,
            55,
            110
          ], <int>[
            241,
            26
          ], <int>[
            80,
            160,
            140,
            77,
            217,
            63,
            81,
            146,
            200,
            229,
            76,
            227,
            242,
            27,
            116,
            18
          ]),
          _obfStr(<int>[
            23,
            27,
            9,
            210,
            37,
            94,
            46,
            227,
            66,
            140,
            130,
            63
          ], <int>[
            245,
            226,
            69,
            119,
            88,
            114,
            117,
            85
          ], <int>[
            68,
            64,
            50,
            215,
            37,
            38,
            214,
            155,
            213,
            6,
            98,
            192,
            47,
            111,
            111,
            72
          ]));
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            182,
            218,
            242,
            219,
            120,
            218,
            19,
            238,
            93,
            47,
            61,
            252
          ], <int>[
            186,
            2
          ], <int>[
            6,
            62,
            116,
            150,
            220,
            172,
            26,
            72,
            141,
            140,
            173,
            222,
            204,
            127,
            252,
            201
          ]),
          '创建视频视图失败: $e');
    }
  }

  Future<void> _mJ7FSWDGmyC() async {
    if (isEngineCreated.value) return;

    try {
      // 申请权限
      await _m61GVtbrHXaU();

      // 创建引擎
      ZegoEngineProfile lBLHgjbq5u7l = ZegoEngineProfile(
        appID,
        ZegoScenario.General,
        appSign: appSign,
        enablePlatformView: true,
      );

      await ZegoExpressEngine.createEngineWithProfile(lBLHgjbq5u7l);

      // 设置回调监听
      _mBCuRUOQNTD();

      isEngineCreated.value = true;
      joinRoom();
      connectionStatus.value = _obfStr(<int>[
        182,
        210,
        194,
        218,
        211,
        7,
        254,
        5,
        169,
        249,
        19,
        230
      ], <int>[
        54,
        220,
        52,
        1,
        21
      ], <int>[
        94,
        238,
        94,
        83,
        37,
        20,
        216,
        130,
        127,
        31,
        249,
        140,
        79,
        106,
        171,
        1
      ]);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            31,
            46,
            46,
            101,
            255,
            222,
            200,
            241,
            191,
            249,
            91,
            208
          ], <int>[
            185,
            191
          ], <int>[
            40,
            243,
            66,
            226,
            19,
            144,
            115,
            218,
            45,
            18,
            131,
            161,
            121,
            125,
            224,
            231
          ]),
          '初始化ZEGO引擎失败: $e');
    }
  }

  void _mBCuRUOQNTD() {
    // 房间状态更新
    ZegoExpressEngine.onRoomStateUpdate = (String pHfdabcd23Rq,
        ZegoRoomState ph8X5YIwEJA,
        int pLt9y62mKjv,
        Map<String, dynamic> p0LWK3bmWRac) {
      if (ph8X5YIwEJA == ZegoRoomState.Connected) {
        isInRoom.value = true;
        connectionStatus.value = _obfStr(<int>[
          190,
          132,
          178,
          19,
          77,
          160,
          178,
          223,
          89,
          104,
          86,
          201
        ], <int>[
          189,
          157,
          196,
          137,
          54
        ], <int>[
          160,
          235,
          195,
          175,
          107,
          169,
          215,
          121,
          59,
          189,
          192,
          169,
          71,
          3,
          219,
          185
        ]);
      } else if (ph8X5YIwEJA == ZegoRoomState.Disconnected) {
        isInRoom.value = false;
        connectionStatus.value = _obfStr(<int>[
          65,
          113,
          186,
          155,
          126,
          245,
          204,
          75,
          11,
          34,
          98,
          118
        ], <int>[
          196,
          79,
          81,
          161,
          153
        ], <int>[
          206,
          66,
          99,
          178,
          146,
          74,
          201,
          234,
          92,
          72,
          194,
          189,
          114,
          250,
          201,
          107
        ]);
      }
    };

    // 房间流更新
    ZegoExpressEngine.onRoomStreamUpdate = (String puXngnbv22Sp,
        ZegoUpdateType pSwOThbmCqGeb,
        List<ZegoStream> pBZdc3bNijNz,
        Map<String, dynamic> peNKhwFL4EF) {
      if (pSwOThbmCqGeb == ZegoUpdateType.Add) {
        for (ZegoStream stream in pBZdc3bNijNz) {
          if (stream.streamID != streamID) {
            playStreamList.add(stream.streamID);
            _mqPTcRCY9pX(stream.streamID);
          }
        }
      } else if (pSwOThbmCqGeb == ZegoUpdateType.Delete) {
        for (ZegoStream stream in pBZdc3bNijNz) {
          playStreamList.remove(stream.streamID);
          _ml679rcx7Frj(stream.streamID);
        }
      }
    };

    // 推流状态更新
    ZegoExpressEngine.onPublisherStateUpdate = (String p8iNOnbrV5U8,
        ZegoPublisherState pTfnNIbgvBWu,
        int pPV52jbhmP0G,
        Map<String, dynamic> pGzs0oUCuJfb) {
      if (pTfnNIbgvBWu == ZegoPublisherState.Publishing) {
        isPublishing.value = true;
      } else if (pTfnNIbgvBWu == ZegoPublisherState.NoPublish) {
        isPublishing.value = false;
      }
    };

    // 拉流状态更新
    ZegoExpressEngine.onPlayerStateUpdate = (String pPX0wMbWETj2,
        ZegoPlayerState pRket2bbuzTp,
        int pTcpubGqi23,
        Map<String, dynamic> pFXnq3dp2HL) {
      if (pRket2bbuzTp == ZegoPlayerState.Playing) {
        isPlaying.value = true;
      } else if (pRket2bbuzTp == ZegoPlayerState.NoPlay) {
        isPlaying.value = false;
      }
    };
  }

  Future<void> _m61GVtbrHXaU() async {
    Map<Permission, PermissionStatus> lms5rCbzKpuc =
        await [Permission.camera, Permission.microphone].request();

    if (lms5rCbzKpuc[Permission.camera] != PermissionStatus.granted ||
        lms5rCbzKpuc[Permission.microphone] != PermissionStatus.granted) {
      throw Exception(_obfStr(<int>[
        122,
        9,
        139,
        75,
        124,
        186,
        168,
        65,
        128,
        103,
        17,
        223
      ], <int>[
        24,
        157,
        18,
        117,
        217,
        152,
        91,
        112,
        24,
        25
      ], <int>[
        103,
        180,
        187,
        33,
        46,
        207,
        62,
        72,
        227,
        40,
        52,
        141,
        64,
        28,
        149,
        203
      ]));
    }
  }

  Future<void> joinRoom() async {
    if (!isEngineCreated.value || isInRoom.value) return;

    isLoading.value = true;
    connectionStatus.value = _obfStr(<int>[
      88,
      111,
      12,
      24,
      65,
      68,
      25,
      74,
      196,
      122,
      153,
      81
    ], <int>[
      247,
      243,
      140,
      121,
      213,
      58,
      248,
      10,
      171
    ], <int>[
      111,
      55,
      176,
      203,
      231,
      224,
      27,
      118,
      234,
      251,
      68,
      67,
      123,
      154,
      251,
      233
    ]);

    try {
      ZegoUser lKQooNSgn1w = ZegoUser.id(userID);
      ZegoRoomConfig lz2duvlulWK = ZegoRoomConfig.defaultConfig();
      lz2duvlulWK.isUserStatusNotify = true;

      await ZegoExpressEngine.instance
          .loginRoom(roomID, lKQooNSgn1w, config: lz2duvlulWK);

      _mVJo4jLf7fJ();

      // 开始推流
      await _mOVCiApzXpR();
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            104,
            117,
            80,
            224,
            97,
            212,
            253,
            152,
            82,
            164,
            121,
            243
          ], <int>[
            222,
            236
          ], <int>[
            79,
            94,
            169,
            44,
            69,
            116,
            59,
            114,
            18,
            46,
            191,
            229,
            42,
            46,
            225,
            99
          ]),
          '加入房间失败: $e');
      connectionStatus.value = _obfStr(<int>[
        60,
        229,
        215,
        227,
        253,
        123,
        7,
        66,
        30,
        226,
        65,
        101
      ], <int>[
        253,
        250,
        5,
        182,
        195,
        39
      ], <int>[
        255,
        238,
        157,
        83,
        34,
        96,
        43,
        152,
        46,
        165,
        119,
        94,
        245,
        113,
        103,
        84
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> leaveRoom() async {
    if (!isInRoom.value) return;

    isLoading.value = true;
    connectionStatus.value = _obfStr(<int>[
      43,
      174,
      0,
      214,
      193,
      1,
      122,
      175,
      95,
      231,
      4,
      170
    ], <int>[
      75,
      180,
      245,
      207,
      81,
      14,
      116,
      77,
      87
    ], <int>[
      247,
      228,
      169,
      120,
      136,
      66,
      71,
      50,
      61,
      4,
      111,
      112,
      1,
      129,
      70,
      81
    ]);

    try {
      // 停止推流
      await _mAsraQnP017();

      // 停止所有拉流
      for (String streamID in playStreamList) {
        await _ml679rcx7Frj(streamID);
      }
      playStreamList.clear();

      // 退出房间
      await ZegoExpressEngine.instance.logoutRoom(roomID);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            90,
            47,
            181,
            127,
            101,
            157,
            45,
            46,
            54,
            131,
            255,
            133
          ], <int>[
            38,
            36
          ], <int>[
            241,
            222,
            195,
            28,
            172,
            65,
            88,
            225,
            109,
            4,
            119,
            167,
            253,
            61,
            127,
            132
          ]),
          '离开房间失败: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _mOVCiApzXpR() async {
    if (isPublishing.value || previewViewID == null) return;

    try {
      // 开始预览
      ZegoCanvas l7X4cc0iJpz = ZegoCanvas.view(previewViewID!);
      await ZegoExpressEngine.instance.startPreview(canvas: l7X4cc0iJpz);

      // 开始推流
      await ZegoExpressEngine.instance.startPublishingStream(streamID);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            118,
            211,
            246,
            5,
            111,
            11,
            21,
            146,
            152,
            45,
            3,
            112
          ], <int>[
            83,
            220
          ], <int>[
            96,
            209,
            254,
            254,
            151,
            183,
            170,
            12,
            27,
            18,
            6,
            195,
            67,
            77,
            117,
            194
          ]),
          '开始推流失败: $e');
    }
  }

  Future<void> _mAsraQnP017() async {
    if (!isPublishing.value) return;

    try {
      await ZegoExpressEngine.instance.stopPublishingStream();
      await ZegoExpressEngine.instance.stopPreview();
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            126,
            20,
            122,
            103,
            204,
            185,
            52,
            29,
            248,
            2,
            197,
            102
          ], <int>[
            169,
            38
          ], <int>[
            112,
            139,
            12,
            99,
            50,
            120,
            157,
            173,
            141,
            48,
            149,
            150,
            222,
            72,
            212,
            212
          ]),
          '停止推流失败: $e');
    }
  }

  Future<void> _mqPTcRCY9pX(String pGUo4qbeVXpeb) async {
    try {
      playViewWidget.value = await ZegoExpressEngine.instance
          .createCanvasView((p2TpYvb53G4B) async {
        playViewID = p2TpYvb53G4B;
        ZegoCanvas lMBKKhb5o3IS = ZegoCanvas.view(playViewID!);
        await ZegoExpressEngine.instance
            .startPlayingStream(pGUo4qbeVXpeb, canvas: lMBKKhb5o3IS);
      });
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            198,
            41,
            73,
            116,
            195,
            255,
            239,
            3,
            55,
            46,
            201,
            230
          ], <int>[
            12,
            197
          ], <int>[
            48,
            36,
            161,
            223,
            72,
            10,
            164,
            149,
            222,
            136,
            75,
            173,
            214,
            202,
            187,
            119
          ]),
          '开始拉流失败: $e');
    }
  }

  Future<void> _ml679rcx7Frj(String pLk9eobKGpD1) async {
    try {
      await ZegoExpressEngine.instance.stopPlayingStream(pLk9eobKGpD1);
    } catch (e) {
      Get.snackbar(
          _obfStr(<int>[
            133,
            30,
            106,
            145,
            48,
            172,
            34,
            62,
            253,
            149,
            175,
            24
          ], <int>[
            23,
            141
          ], <int>[
            48,
            121,
            113,
            155,
            171,
            139,
            190,
            181,
            90,
            236,
            7,
            131,
            177,
            32,
            230,
            82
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
            145,
            171,
            180,
            207,
            125,
            58,
            212,
            57,
            249,
            238,
            31,
            19
          ], <int>[
            152,
            197
          ], <int>[
            14,
            167,
            108,
            86,
            202,
            201,
            183,
            98,
            216,
            29,
            132,
            23,
            28,
            195,
            211,
            246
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
            110,
            187,
            0,
            97,
            186,
            63,
            205,
            83,
            182,
            40,
            72,
            101
          ], <int>[
            196,
            72
          ], <int>[
            137,
            8,
            216,
            126,
            0,
            183,
            10,
            86,
            96,
            96,
            79,
            63,
            206,
            132,
            68,
            255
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
            164,
            124,
            78,
            217,
            79,
            39,
            240,
            237,
            218,
            92,
            92,
            191
          ], <int>[
            152,
            235
          ], <int>[
            244,
            172,
            166,
            123,
            219,
            230,
            66,
            183,
            32,
            40,
            228,
            175,
            88,
            14,
            250,
            25
          ]),
          '切换摄像头失败: $e');
    }
  }

  void _moIFu9t10mcb() async {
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
