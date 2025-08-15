import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zego_express_engine/zego_express_engine.dart';

import '../../services/user_service.dart';

class VideoCallLogic extends GetxController {
  static const int appID = 456299394;
  static const String appSign =
      "2ed2fe83f387a86c5fa5bbcbe2470c39bc2c45e2fb4eb8e10aec06c927008c02";

  final String roomID = "0001";
  final String streamID = "main_stream-${UserService.to.uid}";
  final String userID = UserService.to.uid.toString();

  final RxBool isEngineCreated = false.obs;
  final RxBool isInRoom = false.obs;
  final RxBool isPublishing = false.obs;
  final RxBool isPlaying = false.obs;
  final RxBool isCameraOn = true.obs;
  final RxBool isMicrophoneOn = true.obs;
  final RxBool isLoading = false.obs;
  final RxString connectionStatus = "未连接".obs;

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
    _initZegoEngine();
  }

  @override
  void onClose() {
    _cleanupResources();
    super.onClose();
  }

  Future<void> _createVideoViews() async {
    if (!isEngineCreated.value) {
      Get.snackbar('提示', '引擎未创建，无法创建视频视图');
      return;
    }

    try {
      // 创建预览视图
      Get.snackbar('调试', '开始创建预览视图');
      previewViewWidget.value = await ZegoExpressEngine.instance
          .createCanvasView((viewID) {
            previewViewID = viewID;
            // Set the preview canvas
            ZegoCanvas previewCanvas = ZegoCanvas.view(viewID);

            // Start preview
            ZegoExpressEngine.instance.startPreview(canvas: previewCanvas);
            Get.snackbar('调试', '预览视图ID: $viewID');
          });

      // 创建播放视图
      Get.snackbar('调试', '开始创建播放视图');

      Get.snackbar('成功', '视频视图创建完成');
    } catch (e) {
      Get.snackbar('错误', '创建视频视图失败: $e');
    }
  }

  Future<void> _initZegoEngine() async {
    if (isEngineCreated.value) return;

    try {
      // 申请权限
      await _requestPermissions();

      // 创建引擎
      ZegoEngineProfile profile = ZegoEngineProfile(
        appID,
        ZegoScenario.General,
        appSign: appSign,
        enablePlatformView: true,
      );

      await ZegoExpressEngine.createEngineWithProfile(profile);

      // 设置回调监听
      _setupCallbacks();

      isEngineCreated.value = true;
      joinRoom();
      connectionStatus.value = "引擎已创建";
    } catch (e) {
      Get.snackbar('错误', '初始化ZEGO引擎失败: $e');
    }
  }

  void _setupCallbacks() {
    // 房间状态更新
    ZegoExpressEngine.onRoomStateUpdate =
        (
          String roomID,
          ZegoRoomState state,
          int errorCode,
          Map<String, dynamic> extendedData,
        ) {
          if (state == ZegoRoomState.Connected) {
            isInRoom.value = true;
            connectionStatus.value = "已连接房间";
          } else if (state == ZegoRoomState.Disconnected) {
            isInRoom.value = false;
            connectionStatus.value = "已断开连接";
          }
        };

    // 房间流更新
    ZegoExpressEngine.onRoomStreamUpdate =
        (
          String roomID,
          ZegoUpdateType updateType,
          List<ZegoStream> streamList,
          Map<String, dynamic> extendedData,
        ) {
          if (updateType == ZegoUpdateType.Add) {
            for (ZegoStream stream in streamList) {
              if (stream.streamID != streamID) {
                playStreamList.add(stream.streamID);
                _startPlayingStream(stream.streamID);
              }
            }
          } else if (updateType == ZegoUpdateType.Delete) {
            for (ZegoStream stream in streamList) {
              playStreamList.remove(stream.streamID);
              _stopPlayingStream(stream.streamID);
            }
          }
        };

    // 推流状态更新
    ZegoExpressEngine.onPublisherStateUpdate =
        (
          String streamID,
          ZegoPublisherState state,
          int errorCode,
          Map<String, dynamic> extendedData,
        ) {
          if (state == ZegoPublisherState.Publishing) {
            isPublishing.value = true;
          } else if (state == ZegoPublisherState.NoPublish) {
            isPublishing.value = false;
          }
        };

    // 拉流状态更新
    ZegoExpressEngine.onPlayerStateUpdate =
        (
          String streamID,
          ZegoPlayerState state,
          int errorCode,
          Map<String, dynamic> extendedData,
        ) {
          if (state == ZegoPlayerState.Playing) {
            isPlaying.value = true;
          } else if (state == ZegoPlayerState.NoPlay) {
            isPlaying.value = false;
          }
        };
  }

  Future<void> _requestPermissions() async {
    Map<Permission, PermissionStatus> permissions = await [
      Permission.camera,
      Permission.microphone,
    ].request();

    if (permissions[Permission.camera] != PermissionStatus.granted ||
        permissions[Permission.microphone] != PermissionStatus.granted) {
      throw Exception('需要相机和麦克风权限');
    }
  }

  Future<void> joinRoom() async {
    if (!isEngineCreated.value || isInRoom.value) return;

    isLoading.value = true;
    connectionStatus.value = "正在加入房间...";

    try {
      ZegoUser user = ZegoUser.id(userID);
      ZegoRoomConfig config = ZegoRoomConfig.defaultConfig();
      config.isUserStatusNotify = true;

      await ZegoExpressEngine.instance.loginRoom(roomID, user, config: config);

      _createVideoViews();

      // 开始推流
      await _startPublishing();
    } catch (e) {
      Get.snackbar('错误', '加入房间失败: $e');
      connectionStatus.value = "加入房间失败";
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> leaveRoom() async {
    if (!isInRoom.value) return;

    isLoading.value = true;
    connectionStatus.value = "正在离开房间...";

    try {
      // 停止推流
      await _stopPublishing();

      // 停止所有拉流
      for (String streamID in playStreamList) {
        await _stopPlayingStream(streamID);
      }
      playStreamList.clear();

      // 退出房间
      await ZegoExpressEngine.instance.logoutRoom(roomID);
    } catch (e) {
      Get.snackbar('错误', '离开房间失败: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _startPublishing() async {
    if (isPublishing.value || previewViewID == null) return;

    try {
      // 开始预览
      ZegoCanvas previewCanvas = ZegoCanvas.view(previewViewID!);
      await ZegoExpressEngine.instance.startPreview(canvas: previewCanvas);

      // 开始推流
      await ZegoExpressEngine.instance.startPublishingStream(streamID);
    } catch (e) {
      Get.snackbar('错误', '开始推流失败: $e');
    }
  }

  Future<void> _stopPublishing() async {
    if (!isPublishing.value) return;

    try {
      await ZegoExpressEngine.instance.stopPublishingStream();
      await ZegoExpressEngine.instance.stopPreview();
    } catch (e) {
      Get.snackbar('错误', '停止推流失败: $e');
    }
  }

  Future<void> _startPlayingStream(String streamID) async {
    try {
      playViewWidget.value = await ZegoExpressEngine.instance.createCanvasView((
        viewID,
      ) async {
        playViewID = viewID;
        ZegoCanvas playCanvas = ZegoCanvas.view(playViewID!);
        await ZegoExpressEngine.instance.startPlayingStream(
          streamID,
          canvas: playCanvas,
        );
      });
    } catch (e) {
      Get.snackbar('错误', '开始拉流失败: $e');
    }
  }

  Future<void> _stopPlayingStream(String streamID) async {
    try {
      await ZegoExpressEngine.instance.stopPlayingStream(streamID);
    } catch (e) {
      Get.snackbar('错误', '停止拉流失败: $e');
    }
  }

  void toggleCamera() async {
    isCameraOn.value = !isCameraOn.value;
    try {
      await ZegoExpressEngine.instance.enableCamera(isCameraOn.value);
    } catch (e) {
      Get.snackbar('错误', '切换摄像头失败: $e');
      isCameraOn.value = !isCameraOn.value; // 恢复状态
    }
  }

  void toggleMicrophone() async {
    isMicrophoneOn.value = !isMicrophoneOn.value;
    try {
      await ZegoExpressEngine.instance.muteMicrophone(!isMicrophoneOn.value);
    } catch (e) {
      Get.snackbar('错误', '切换麦克风失败: $e');
      isMicrophoneOn.value = !isMicrophoneOn.value; // 恢复状态
    }
  }

  void switchCamera() async {
    try {
      await ZegoExpressEngine.instance.useFrontCamera(true);
    } catch (e) {
      Get.snackbar('错误', '切换摄像头失败: $e');
    }
  }

  void _cleanupResources() async {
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
